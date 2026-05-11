import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:math';
import '../data/user_data_service.dart';
import '../data/tribe_data.dart';
import '../app/widgets/app_shell.dart';
import '../app/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController _searchController;
  List<Map<String, dynamic>> _searchResults = [];
  List<String> _tribesVisited = [];
  bool _onboardingShown = false;

  final TextEditingController _nameController = TextEditingController();
  String? _nameError;
  String? _ethnicityError;
  String _userName = 'Guest';
  String _selectedEthnicity = '';


  final List<Map<String, dynamic>> _allTribes = [
    {'id': 'maranao', 'name': 'Maranao', 'cluster': 'Danaw', 'group': 'moro'},
    {'id': 'maguindanao', 'name': 'Maguindanao', 'cluster': 'Danaw', 'group': 'moro'},
    {'id': 'iranun', 'name': 'Iranun', 'cluster': 'Danaw', 'group': 'moro'},
    {'id': 'tausug', 'name': 'Tausug', 'cluster': 'Tausug', 'group': 'moro'},
    {'id': 'sama', 'name': 'Sama', 'cluster': 'Sama-Bajaw', 'group': 'moro'},
    {'id': 'badjao', 'name': 'Badjao', 'cluster': 'Sama-Bajaw', 'group': 'moro'},
    {'id': 'jama-mapun', 'name': 'Jamap Mapun', 'cluster': 'Sama-Bajaw', 'group': 'moro'},
    {'id': 'yakan', 'name': 'Yakan', 'cluster': 'Sama-Bajaw', 'group': 'moro'},
    {'id': 'kagan', 'name': 'Kagan', 'cluster': 'Kalagan', 'group': 'moro'},
    {'id': 'sangil', 'name': 'Sangil', 'cluster': 'Sangir', 'group': 'moro'},
    {'id': 'kalibugan', 'name': 'Kalibugan', 'cluster': 'Subanen', 'group': 'moro'},
    {'id': 'jama-mapun', 'name': 'Jama Mapun', 'cluster': 'Sama-Bajaw', 'group': 'moro'},
    {'id': 'tagakaulo', 'name': 'Tagakaulo', 'cluster': 'Tagakaulo', 'group': 'lumad'},
    {'id': 'higaonon', 'name': 'Higaonon', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'bukidnon', 'name': 'Bukidnon', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'matigsalug', 'name': 'Matigsalug', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'tigwahanon', 'name': 'Tigwahanon', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'umayamnon', 'name': 'Umayamnon', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'western-bukidnon', 'name': 'Western Bukidnon', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'talaandig', 'name': 'Talaandig', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'banwaon', 'name': 'Banwaon', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'ata-manobo', 'name': 'Ata Manobo', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'dulangan-manobo', 'name': 'Dulangan Manobo', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'arumanen-manobo', 'name': 'Arumanen Manobo', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'kamigin', 'name': 'Kamigin', 'cluster': 'Manobo', 'group': 'lumad'},
    {'id': 'bagobo-tagabawa', 'name': 'Bagobo-Tagabawa', 'cluster': 'Bagobo', 'group': 'lumad'},
    {'id': 'bagobo-klata', 'name': 'Bagobo-Klata', 'cluster': 'Bagobo', 'group': 'lumad'},
    {'id': 'bagobo-obo', 'name': 'Bagobo-Obo', 'cluster': 'Bagobo', 'group': 'lumad'},
    {'id': 'mandaya', 'name': 'Mandaya', 'cluster': 'Mandaya', 'group': 'lumad'},
    {'id': 'subanon', 'name': 'Subanon', 'cluster': 'Subanen', 'group': 'lumad'},
    {'id': 'tboli', 'name': "T'boli", 'cluster': 'Bilic', 'group': 'lumad'},
    {'id': 'blaan', 'name': "B'laan", 'cluster': 'Bilic', 'group': 'lumad'},
    {'id': 'teduray', 'name': 'Teduray', 'cluster': 'Bilic', 'group': 'lumad'},
    {'id': 'lambangian', 'name': 'Lambangian', 'cluster': 'Bilic', 'group': 'lumad'},
    {'id': 'mamanwa', 'name': 'Mamanwa', 'cluster': 'Negrito', 'group': 'lumad'},
  ];

  final List<Map<String, dynamic>> _allClusters = [
    {'id': 'danaw-cluster', 'name': 'Danaw Cluster', 'group': 'moro'},
    {'id': 'tausug-cluster', 'name': 'Tausug Cluster', 'group': 'moro'},
    {'id': 'sama-bajaw-cluster', 'name': 'Sama-Bajaw Cluster', 'group': 'moro'},
    {'id': 'kalagan-cluster', 'name': 'Kalagan Cluster', 'group': 'moro'},
    {'id': 'sangir-cluster', 'name': 'Sangir Cluster', 'group': 'moro'},
    {'id': 'subanen-cluster', 'name': 'Subanen Cluster', 'group': 'moro'},
    {'id': 'tagakaulo-cluster', 'name': 'Tagakaulo Cluster', 'group': 'lumad'},
    {'id': 'manobo-family', 'name': 'Manobo Family', 'group': 'lumad'},
    {'id': 'bagobo-family', 'name': 'Bagobo Family', 'group': 'lumad'},
    {'id': 'mandaya-family', 'name': 'Mandaya Family', 'group': 'lumad'},
    {'id': 'subanen-family', 'name': 'Subanen Family', 'group': 'lumad'},
    {'id': 'bilic-group', 'name': 'Bilic Group', 'group': 'lumad'},
    {'id': 'negrito-group', 'name': 'Negrito Group', 'group': 'lumad'},
  ];

  final List<Map<String, dynamic>> _popularTribePool = [
    {'id': 'maguindanao', 'name': 'Maguindanao', 'group': 'moro', 'notable': 'Masters of Okir Art', 'emoji': '🕌'},
    {'id': 'maranao', 'name': 'Maranao', 'group': 'moro', 'notable': 'Kulintang Music', 'emoji': '🎵'},
    {'id': 'tausug', 'name': 'Tausug', 'group': 'moro', 'notable': 'Sulu Sultanate Heritage', 'emoji': '⚔️'},
    {'id': 'sama', 'name': 'Sama', 'group': 'moro', 'notable': 'Igal Dance Tradition', 'emoji': '🚤'},
    {'id': 'yakan', 'name': 'Yakan', 'group': 'moro', 'notable': 'Intricate Weaving', 'emoji': '🧵'},
    {'id': 'badjao', 'name': 'Badjao', 'group': 'moro', 'notable': 'Sea Nomad Culture', 'emoji': '🌊'},
    {'id': 'iranun', 'name': 'Iranun', 'group': 'moro', 'notable': 'Maritime Trading Legacy', 'emoji': '⚓'},
    {'id': 'kagan', 'name': 'Kagan', 'group': 'moro', 'notable': 'Kalagan Cultural Links', 'emoji': '🛶'},
    {'id': 'teduray', 'name': 'Teduray', 'group': 'lumad', 'notable': 'Mountain Dwellers', 'emoji': '🏔️'},
    {'id': 'tboli', 'name': "T'boli", 'group': 'lumad', 'notable': 'Dreamweaver Tradition', 'emoji': '🎨'},
    {'id': 'higaonon', 'name': 'Higaonon', 'group': 'lumad', 'notable': 'Highland Heritage', 'emoji': '🏞️'},
    {'id': 'mandaya', 'name': 'Mandaya', 'group': 'lumad', 'notable': 'Beadwork and Textile Art', 'emoji': '🧶'},
  ];
  late List<Map<String, dynamic>> _popularTribes;

  void _shufflePopularTribes() {
    final shuffled = List<Map<String, dynamic>>.from(_popularTribePool);
    shuffled.shuffle(Random());
    _popularTribes = shuffled.take(7).toList();
  }

@override
  void initState() {
    super.initState();
    _shufflePopularTribes();
    _searchController = TextEditingController();
    _searchController.addListener(_onSearchChanged);
    _loadVisitedTribes();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    final data = await UserDataService.loadUserData();
    if (mounted && data.firstVisit && !_onboardingShown) {
      _onboardingShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showOnboardingDialog();
      });
    }
  }

  Future<void> _loadVisitedTribes() async {
    final data = await UserDataService.loadUserData();
    if (mounted) {
      setState(() {
        _tribesVisited = data.tribesVisited;
      });
    }
  }

  void _showOnboardingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          return AlertDialog(
            backgroundColor: AppTheme.cardBackground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: AppTheme.primary, width: 2),
            ),
            title: Text(
              'Welcome!',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(color: AppTheme.primary),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Let\'s personalize your MindaKnow journey.',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                Text(
                  'Your name',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    hintText: 'Enter your name',
                    errorText: _nameError,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _nameError != null ? AppTheme.errorColor : AppTheme.border,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  onChanged: (value) {
                    _userName = value;
                    if (_nameError != null && value.isNotEmpty) {
                      setDialogState(() => _nameError = null);
                    }
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Your ethnicity',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: 8),
                if (_ethnicityError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _ethnicityError!,
                      style: TextStyle(color: AppTheme.errorColor, fontSize: 12),
                    ),
                  ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _ethnicities.map((eth) {
                    final isSelected = _selectedEthnicity == eth['id'];
                    return FilterChip(
                      label: Text(eth['label']!),
                      selected: isSelected,
                      onSelected: (selected) {
                        setDialogState(() {
                          _selectedEthnicity = selected ? eth['id']! : '';
                          if (_ethnicityError != null) _ethnicityError = null;
                        });
                      },
                      backgroundColor: AppTheme.muted,
                      selectedColor: AppTheme.primary.withValues(alpha: 0.2),
                      side: BorderSide(
                        color: isSelected ? AppTheme.primary : AppTheme.border,
                        width: isSelected ? 2 : 1,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  bool hasError = false;
                  if (_userName.isEmpty) {
                    setDialogState(() => _nameError = 'Please enter your name');
                    hasError = true;
                  }
                  if (_selectedEthnicity.isEmpty) {
                    setDialogState(() => _ethnicityError = 'Please select an ethnicity');
                    hasError = true;
                  }
                  if (!hasError) {
                    final data = await UserDataService.loadUserData();
                    final updated = data.copyWith(
                      userName: _userName,
                      ethnicity: _selectedEthnicity,
                      firstVisit: false,
                    );
                    await UserDataService.saveUserData(updated);
                    if (dialogContext.mounted) Navigator.pop(dialogContext);
                  }
                },
                child: Text(
                  'Continue',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  final List<Map<String, String>> _ethnicities = [
    {'id': 'moro', 'label': 'Moro'},
    {'id': 'lumad', 'label': 'Lumad'},
    {'id': 'visayan', 'label': 'Visayan'},
    {'id': 'tagalog', 'label': 'Tagalog'},
    {'id': 'ilocano', 'label': 'Ilocano'},
    {'id': 'other', 'label': 'Other'},
  ];

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() => _searchResults = []);
      return;
    }

    // Priority 1: Tribes matched by name or cluster
    final tribeByName = _allTribes
        .where((t) =>
            t['name'].toLowerCase().contains(query) ||
            t['cluster'].toLowerCase().contains(query))
        .take(6)
        .map((t) => {...t, 'resultType': 'tribe'})
        .toList();

    // Priority 2: Clusters matched by name
    final clusterByName = _allClusters
        .where((c) => c['name'].toLowerCase().contains(query))
        .take(3)
        .map((c) {
          final clusterName = c['name'].toLowerCase().replaceAll(' cluster', '').replaceAll(' family', '').replaceAll(' group', '');
          final matchingTribes = _allTribes.where((t) => t['cluster'].toLowerCase().contains(clusterName)).toList();
          return {
            ...c,
            'resultType': 'cluster',
            'cluster': c['name'],
            'tribeCount': matchingTribes.length,
            'tribeNames': matchingTribes.take(3).map((t) => t['name'] as String).toList(),
          };
        })
        .toList();

    // Priority 3: Tribes matched by group (moro/lumad) only
    final tribeByGroup = _allTribes
        .where((t) =>
            t['group'].toLowerCase().contains(query) &&
            !t['name'].toLowerCase().contains(query) &&
            !t['cluster'].toLowerCase().contains(query))
        .take(6)
        .map((t) => {...t, 'resultType': 'tribe'})
        .toList();

    // Priority 4: Clusters matched by group (moro/lumad) only
    final clusterByGroup = _allClusters
        .where((c) =>
            c['group'].toLowerCase().contains(query) &&
            !c['name'].toLowerCase().contains(query))
        .take(3)
        .map((c) {
          final clusterName = c['name'].toLowerCase().replaceAll(' cluster', '').replaceAll(' family', '').replaceAll(' group', '');
          final matchingTribes = _allTribes.where((t) => t['cluster'].toLowerCase().contains(clusterName)).toList();
          return {
            ...c,
            'resultType': 'cluster',
            'cluster': c['name'],
            'tribeCount': matchingTribes.length,
            'tribeNames': matchingTribes.take(3).map((t) => t['name'] as String).toList(),
          };
        })
        .toList();

    setState(() {
      _searchResults = [
        ...tribeByName,
        ...clusterByName,
        ...tribeByGroup,
        ...clusterByGroup,
      ].take(8).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Home',
      showBottomNav: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            _buildSearchBar(),
            const SizedBox(height: 28),

            // Hero section
            _buildHeroSection(),
            const SizedBox(height: 28),

            // Explore by Group
            _buildExploreByGroup(),
            const SizedBox(height: 28),

            // Quick Access
            _buildQuickAccess(),
            const SizedBox(height: 28),

            // Recently Visited
            _buildRecentlyVisited(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search by tribe or cluster…',
            prefixIcon: const Icon(Icons.search, color: AppTheme.mutedForeground),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, color: AppTheme.mutedForeground),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _searchResults = []);
                    },
                  )
                : null,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: AppTheme.border, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: AppTheme.border, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: AppTheme.primary, width: 2),
            ),
            fillColor: AppTheme.cardBackground,
            filled: true,
          ),
        ),
        if (_searchResults.isNotEmpty) ...[
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.border, width: 2),
              boxShadow: [AppTheme.tribalShadow],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...List.generate(_searchResults.length, (index) {
                    final item = _searchResults[index];
                    final isLast = index == _searchResults.length - 1;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _SearchResultTile(
                          item: item,
                          onTap: () {
                            if (item['resultType'] == 'cluster') {
                              context.push('/cluster/${item['id']}');
                            } else {
                              context.push('/tribe/${item['id']}');
                            }
                            _searchController.clear();
                            setState(() => _searchResults = []);
                          },
                        ),
                        if (!isLast)
                          const Divider(height: 1, color: AppTheme.border),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildHeroSection() {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: AppTheme.maroonGradient,
              shape: BoxShape.circle,
              boxShadow: [AppTheme.tribalShadow],
            ),
            child: Icon(
              Icons.language_rounded,
              size: 64,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'MindaKnow',
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(color: AppTheme.primary),
          ),
          const SizedBox(height: 12),
          Text(
            'Journey through the rich tapestry of Mindanao\'s indigenous tribes — their language, art, music, and traditions.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  height: 1.5,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildExploreByGroup() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.stars_rounded, color: AppTheme.gold, size: 20),
            const SizedBox(width: 8),
            Text(
              'Explore by Group',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _AnimatedCard(
                onTap: () => context.push('/moro'),
                isMoro: true,
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: AppTheme.jalapenovGradient,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [AppTheme.tribalShadow],
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.3,
                          child: CustomPaint(
                            painter: _FloralPatternPainter(),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.4),
                                Colors.transparent,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Moro',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black
                                                .withValues(alpha: 0.3),
                                            blurRadius: 4,
                                          ),
                                        ],
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Okir motifs · Coastal tribes',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: Colors.white.withValues(alpha: 0.8),
                                        fontSize: 11,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _AnimatedCard(
                onTap: () => context.push('/lumad'),
                isMoro: false,
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: AppTheme.lumadGradient,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [AppTheme.tribalShadow],
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.3,
                          child: CustomPaint(
                            painter: _DiamondPatternPainter(),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.4),
                                Colors.transparent,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Lumad',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black
                                                .withValues(alpha: 0.3),
                                            blurRadius: 4,
                                          ),
                                        ],
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Geometric art · Highland tribes',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: Colors.white.withValues(alpha: 0.8),
                                        fontSize: 11,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAccess() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Access',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _popularTribes.length,
            itemBuilder: (context, index) {
              final tribe = _popularTribes[index];
              final isMoro = tribe['group'] == 'moro';

              return Padding(
                padding: EdgeInsets.only(
                  right: 12,
                  left: index == 0 ? 0 : 0,
                ),
                child: _QuickAccessCard(
                  tribeId: tribe['id']!,
                  tribeName: tribe['name']!,
                  isMoro: isMoro,
                  onTap: () => context.push('/tribe/${tribe['id']}'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _getTribeName(String tribeId) {
    final tribeNames = {
      'maranao': 'Maranao',
      'maguindanao': 'Maguindanao',
      'iranun': 'Iranun',
      'tausug': 'Tausug',
      'sama': 'Sama',
      'badjao': 'Badjao',
      'jama-mapun': 'Jamap Mapun',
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
      'blaan': "B'laan",
      'teduray': 'Teduray',
      'lambangian': 'Lambangian',
      'mamanwa': 'Mamanwa',
    };
    return tribeNames[tribeId] ?? tribeId;
  }

  int _getTribeCountInCluster(String clusterName) {
    final normalized = clusterName.toLowerCase().replaceAll(' cluster', '').replaceAll(' family', '').replaceAll(' group', '');
    return _allTribes.where((t) => t['cluster'].toLowerCase().contains(normalized)).length;
  }

  Widget _buildRecentlyVisited() {
    if (_tribesVisited.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.history, color: AppTheme.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Recently Visited',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.cardBackground,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.border, width: 2),
              boxShadow: [AppTheme.cardShadow],
            ),
            child: Text(
              'No tribes visited yet. Start exploring above!',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      );
    }

    final recentTribes = _tribesVisited.take(5).toList().reversed.toList(); // Last 5, most recent first

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.history, color: AppTheme.primary, size: 20),
            const SizedBox(width: 8),
            Text(
              'Recently Visited',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.cardBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.border, width: 2),
            boxShadow: [AppTheme.cardShadow],
          ),
          child: Column(
            children: [
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: recentTribes.length,
                  itemBuilder: (context, index) {
                    final tribeId = recentTribes[index];
                    final tribeName = _getTribeName(tribeId);
                    return Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: _AnimatedCard(
                        onTap: () => context.push('/tribe/$tribeId'),
                        child: Container(
                          width: 140,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppTheme.primary, AppTheme.primary.withValues(alpha: 0.7)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [AppTheme.cardShadow],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tribeName,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (recentTribes.length > 5)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: TextButton(
                    onPressed: () => context.push('/profile'),
                    child: Text('View all'),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickAccessCard extends StatefulWidget {
  final String tribeId;
  final String tribeName;
  final bool isMoro;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.tribeId,
    required this.tribeName,
    required this.isMoro,
    required this.onTap,
  });

  @override
  State<_QuickAccessCard> createState() => _QuickAccessCardState();
}

class _QuickAccessCardState extends State<_QuickAccessCard>
    with SingleTickerProviderStateMixin {
  TribeData? _tribeData;
  bool _loading = true;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _loadTribeData();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadTribeData() async {
    final data = await getTribeData(widget.tribeId);
    if (mounted) {
      setState(() {
        _tribeData = data;
        _loading = false;
      });
    }
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();
  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onTap();
  }
  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: Container(
          width: 168,
          decoration: BoxDecoration(
            gradient: widget.isMoro
                ? AppTheme.jalapenovGradient
                : AppTheme.lumadGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [AppTheme.tribalShadow],
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Opacity(
                  opacity: 0.15,
                  child: CustomPaint(
                    painter: widget.isMoro
                        ? _FloralPatternPainter()
                        : _DiamondPatternPainter(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    if (_loading)
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                      )
                    else if (_tribeData?.icon != null)
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          _tribeData!.icon!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Center(
                            child: Text(
                              _tribeData!.emoji,
                              style: const TextStyle(fontSize: 22),
                            ),
                          ),
                        ),
                      )
                    else
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            _tribeData?.emoji ?? '🌿',
                            style: const TextStyle(fontSize: 22),
                          ),
                        ),
                      ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              widget.isMoro ? 'Moro' : 'Lumad',
                              style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                                color: widget.isMoro
                                    ? AppTheme.gold
                                    : AppTheme.lumadYellow,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.tribeName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedCard extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  final bool isMoro;

  const _AnimatedCard({
    required this.onTap,
    required this.child,
    this.isMoro = true,
  });

  @override
  State<_AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<_AnimatedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _controller.reverse();
    widget.onTap();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              decoration: BoxDecoration(
                boxShadow: [
                  _isPressed
                      ? AppTheme.tribalShadow.copyWith(
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        )
                      : AppTheme.tribalShadow,
                ],
              ),
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}

class _PopScaleTile extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const _PopScaleTile({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1.0, end: 1.0),
        duration: const Duration(milliseconds: 150),
        builder: (context, value, child) {
          return Transform.scale(scale: value, child: child);
        },
        child: child,
      ),
    );
  }
}

class _FloralPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    // Draw simple floral pattern
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    canvas.drawCircle(Offset(centerX, centerY), 3, paint..style = PaintingStyle.fill);

    for (int i = 0; i < 5; i++) {
      final angle = (i * 72) * 3.14159 / 180;
      final x = centerX + 15 * cos(angle);
      final y = centerY + 15 * sin(angle);
      canvas.drawCircle(Offset(x, y), 2, paint..style = PaintingStyle.fill);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _DiamondPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.25)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // Draw diamond pattern
    final spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        final path = Path();
        path.moveTo(x + spacing / 2, y);
        path.lineTo(x + spacing, y + spacing / 2);
        path.lineTo(x + spacing / 2, y + spacing);
        path.lineTo(x, y + spacing / 2);
        path.close();
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _SearchResultTile extends StatefulWidget {
  final Map<String, dynamic> item;
  final VoidCallback onTap;

  const _SearchResultTile({required this.item, required this.onTap});

  @override
  State<_SearchResultTile> createState() => _SearchResultTileState();
}

class _SearchResultTileState extends State<_SearchResultTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 80),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();
  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onTap();
  }
  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    final isCluster = widget.item['resultType'] == 'cluster';
    final tribeNames = (widget.item['tribeNames'] as List<dynamic>?)?.cast<String>() ?? [];
    final showQuantityBadge = (widget.item['tribeCount'] as int? ?? 0) > 3;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 80),
              color: _controller.isAnimating
                  ? (widget.item['group'] == 'moro'
                      ? AppTheme.jalapeno.withValues(alpha: 0.07)
                      : AppTheme.lumadBright.withValues(alpha: 0.07))
                  : Colors.transparent,
              child: child,
            ),
          );
        },
        child: Container(
          color: AppTheme.cardBackground.withValues(alpha: 0.8),
          child: SizedBox(
            height: 66,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  if (!isCluster) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: widget.item['group'] == 'moro'
                            ? AppTheme.jalapeno.withValues(alpha: 0.2)
                            : AppTheme.lumadBright.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        widget.item['group'] == 'moro' ? 'Moro' : 'Lumad',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: widget.item['group'] == 'moro' ? AppTheme.jalapeno : AppTheme.lumadBright,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.item['name'],
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.item['cluster'],
                            style: Theme.of(context).textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: widget.item['group'] == 'moro'
                            ? AppTheme.jalapeno.withValues(alpha: 0.2)
                            : AppTheme.lumadBright.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        widget.item['group'] == 'moro' ? 'Moro' : 'Lumad',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: widget.item['group'] == 'moro' ? AppTheme.jalapeno : AppTheme.lumadBright,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.item['name'],
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Wrap(
                            spacing: 4,
                            runSpacing: 2,
                            children: [
                              ...tribeNames.take(2).map((name) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppTheme.gold.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  name,
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.gold,
                                  ),
                                ),
                              )),
                              if (showQuantityBadge)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.muted.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '+${(widget.item['tribeCount'] as int) - 2}',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.mutedForeground,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                  const Icon(Icons.chevron_right, color: AppTheme.mutedForeground),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
