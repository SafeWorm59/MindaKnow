import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/widgets/app_shell.dart';
import '../app/theme/app_theme.dart';
import '../data/tribe_data.dart';

class GroupSelectionScreen extends StatefulWidget {
  final String group;

  const GroupSelectionScreen({super.key, required this.group});

  @override
  State<GroupSelectionScreen> createState() => _GroupSelectionScreenState();
}

class _GroupSelectionScreenState extends State<GroupSelectionScreen> {
  final Map<String, List<_ClusterIcon>> _clusterIcons = {};
  final Map<String, bool> _loadingIcons = {};

  final List<Map<String, dynamic>> _moroClusters = [
    {
      'id': 'danaw-cluster',
      'name': 'Danaw Cluster',
      'notable': 'Lake-dwelling people known for fishing and trade',
      'emoji': '🎣',
      'tribeIds': ['maranao', 'maguindanao', 'iranun'],
    },
    {
      'id': 'tausug-cluster',
      'name': 'Tausug Cluster',
      'notable': 'Sea-faring people of the Sulu Archipelago',
      'emoji': '⛵',
      'tribeIds': ['tausug'],
    },
    {
      'id': 'sama-bajaw-cluster',
      'name': 'Sama–Bajaw Cluster',
      'notable': 'Sea nomads of the southern islands',
      'emoji': '🚤',
      'tribeIds': ['sama', 'badjao', 'jama-mapun', 'yakan'],
    },
    {
      'id': 'kalagan-cluster',
      'name': 'Kalagan Cluster',
      'notable': 'Coastal dwellers of Davao Gulf',
      'emoji': '🏖️',
      'tribeIds': ['kagan'],
    },
    {
      'id': 'sangir-cluster',
      'name': 'Sangir Cluster',
      'notable': 'Volcanic island dwellers',
      'emoji': '🌋',
      'tribeIds': ['sangil'],
    },
    {
      'id': 'subanen-cluster',
      'name': 'Subanen Cluster',
      'notable': 'Highland farmers of Zamboanga',
      'emoji': '🌾',
      'tribeIds': ['kalibugan'],
    },
  ];

  final List<Map<String, dynamic>> _lumadClusters = [
    {
      'id': 'manobo-family',
      'name': 'Manobo Family',
      'notable': 'Indigenous peoples of central Mindanao highlands',
      'emoji': '🏔️',
      'tribeIds': ['higaonon', 'bukidnon', 'matigsalug', 'tigwahanon', 'umayamnon'],
    },
    {
      'id': 'bagobo-family',
      'name': 'Bagobo Family',
      'notable': 'Painters and weavers of Davao region',
      'emoji': '🎨',
      'tribeIds': ['bagobo-tagabawa', 'bagobo-klata', 'bagobo-obo'],
    },
    {
      'id': 'mandaya-family',
      'name': 'Mandaya Family',
      'notable': 'Noble people of eastern Mindanao',
      'emoji': '👑',
      'tribeIds': ['mandaya'],
    },
    {
      'id': 'subanen-family',
      'name': 'Subanen Family',
      'notable': 'Highland farmers of Zamboanga Peninsula',
      'emoji': '🌱',
      'tribeIds': ['subanon'],
    },
    {
      'id': 'bilic-group',
      'name': 'Bilic Group',
      'notable': "Blaan, T'boli, and Teduray peoples",
      'emoji': '🕊️',
      'tribeIds': ['tboli', 'blaan', 'teduray', 'lambangian'],
    },
    {
      'id': 'negrito-group',
      'name': 'Negrito Group',
      'notable': 'First peoples of Mindanao',
      'emoji': '🌴',
      'tribeIds': ['mamanwa'],
    },
    {
      'id': 'tagakaulo-cluster',
      'name': 'Tagakaulo Cluster',
      'notable': 'Inland Kalagan people',
      'emoji': '🏞️',
      'tribeIds': ['tagakaulo'],
    },
  ];

  List<Map<String, dynamic>> get _clusters =>
      widget.group == 'moro' ? _moroClusters : _lumadClusters;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadAllClusterIcons());
  }

  Future<void> _loadAllClusterIcons() async {
    for (final cluster in _clusters) {
      final clusterId = cluster['id'] as String;
      final tribeIds = (cluster['tribeIds'] as List).cast<String>();
      final icons = <_ClusterIcon>[];

      setState(() => _loadingIcons[clusterId] = true);

      for (final id in tribeIds) {
        final data = await getTribeData(id);
        if (data.icon != null) {
          icons.add(_ClusterIcon(iconPath: data.icon!, tribeId: id));
        } else {
          icons.add(_ClusterIcon(iconPath: '', tribeId: id, emoji: data.emoji));
        }
      }

      if (!mounted) return;
      setState(() {
        _clusterIcons[clusterId] = icons;
        _loadingIcons[clusterId] = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMoro = widget.group == 'moro';

    return AppShell(
      title: isMoro ? 'Moro' : 'Lumad',
      variant: isMoro ? 'jalapeno' : 'lumad',
      pattern: isMoro ? 'floral' : 'diamonds',
      showBack: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: isMoro
                    ? AppTheme.jalapenovGradient
                    : AppTheme.lumadGradient,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [AppTheme.tribalShadow],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isMoro ? 'Islamized peoples' : 'Indigenous peoples',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isMoro ? 'Moro Tribes' : 'Lumad Tribes',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontSize: 32,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isMoro
                        ? 'Coastal and lake-dwelling communities renowned for okir art, kulintang music, and rich textile traditions.'
                        : 'Highland and forest-dwelling indigenous peoples celebrated for geometric art, woven textiles, and ancestral wisdom.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text('Clusters', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),

            ..._clusters.map((cluster) {
              final clusterId = cluster['id'] as String;
              final clusterName = cluster['name'] as String;
              final clusterNotable = cluster['notable'] as String;
              final clusterEmoji = cluster['emoji'] as String;
              final clusterTribes = (cluster['tribeIds'] as List).cast<String>();
              final icons = _clusterIcons[clusterId] ?? [];
              final loading = _loadingIcons[clusterId] ?? true;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ClusterCard(
                  clusterId: clusterId,
                  clusterName: clusterName,
                  clusterNotable: clusterNotable,
                  clusterEmoji: clusterEmoji,
                  clusterTribes: clusterTribes,
                  icons: icons,
                  loading: loading,
                  isMoro: isMoro,
                  onTap: () => context.push('/cluster/$clusterId'),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _tribeDisplayName(String tribeId) {
    final overrides = {
      'jama-mapun': 'Jamap Mapun',
      'tboli': "T'boli",
      'blaan': "B'laan",
    };
    return overrides[tribeId] ??
        tribeId
            .replaceAll('-', ' ')
            .split(' ')
            .map((w) => w.isEmpty
                ? ''
                : '${w[0].toUpperCase()}${w.substring(1)}')
            .join(' ');
  }
}

class _ClusterCard extends StatefulWidget {
  final String clusterId;
  final String clusterName;
  final String clusterNotable;
  final String clusterEmoji;
  final List<String> clusterTribes;
  final List<_ClusterIcon> icons;
  final bool loading;
  final bool isMoro;
  final VoidCallback onTap;

  const _ClusterCard({
    required this.clusterId,
    required this.clusterName,
    required this.clusterNotable,
    required this.clusterEmoji,
    required this.clusterTribes,
    required this.icons,
    required this.loading,
    required this.isMoro,
    required this.onTap,
  });

  @override
  State<_ClusterCard> createState() => _ClusterCardState();
}

class _ClusterCardState extends State<_ClusterCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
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
              duration: const Duration(milliseconds: 100),
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _controller.isAnimating
                      ? (widget.isMoro ? AppTheme.jalapeno : AppTheme.lumadBright)
                      : (widget.isMoro
                          ? AppTheme.jalapeno.withValues(alpha: 0.3)
                          : AppTheme.lumadBright.withValues(alpha: 0.3)),
                  width: 2,
                ),
                boxShadow: [
                  _controller.isAnimating
                      ? AppTheme.cardShadow.copyWith(
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        )
                      : AppTheme.cardShadow,
                ],
              ),
              child: child,
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _ClusterIconBox(
                icons: widget.icons,
                loading: widget.loading,
                fallbackEmoji: widget.clusterEmoji,
                isMoro: widget.isMoro,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.clusterName,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.clusterNotable,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: [
                        ...widget.clusterTribes.take(3).map<Widget>((tribeId) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: widget.isMoro
                                  ? AppTheme.jalapeno.withValues(alpha: 0.15)
                                  : AppTheme.lumadBright.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _tribeDisplayNameStatic(tribeId),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    fontSize: 9,
                                    color: widget.isMoro
                                        ? AppTheme.jalapeno
                                        : AppTheme.lumadBright,
                                  ),
                            ),
                          );
                        }).toList(),
                        if (widget.clusterTribes.length > 3)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.muted,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '+${widget.clusterTribes.length - 3}',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    fontSize: 9,
                                    color: AppTheme.mutedForeground,
                                  ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                color: widget.isMoro ? AppTheme.jalapeno : AppTheme.lumadBright,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _tribeDisplayNameStatic(String tribeId) {
    final overrides = {
      'jama-mapun': 'Jamap Mapun',
      'tboli': "T'boli",
      'blaan': "B'laan",
    };
    return overrides[tribeId] ??
        tribeId
            .replaceAll('-', ' ')
            .split(' ')
            .map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}')
            .join(' ');
  }
}

class _ClusterIcon {
  final String iconPath;
  final String tribeId;
  final String emoji;

  const _ClusterIcon({
    required this.iconPath,
    required this.tribeId,
    this.emoji = '🏛️',
  });
}

class _ClusterIconBox extends StatefulWidget {
  final List<_ClusterIcon> icons;
  final bool loading;
  final String fallbackEmoji;
  final bool isMoro;

  const _ClusterIconBox({
    required this.icons,
    required this.loading,
    required this.fallbackEmoji,
    required this.isMoro,
  });

  @override
  State<_ClusterIconBox> createState() => _ClusterIconBoxState();
}

class _ClusterIconBoxState extends State<_ClusterIconBox> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
    if (widget.icons.length > 1) {
      _startCycling();
    }
  }

  void _startCycling() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 1500));
      if (!mounted || widget.icons.length <= 1) return false;
      setState(() {
        _currentIndex = (_currentIndex + 1) % widget.icons.length;
      });
      _controller.forward(from: 0.0);
      return true;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF4A4A4A),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: _buildContent(),
    );
  }

  Widget _buildContent() {
    if (widget.loading || widget.icons.isEmpty) {
      return Center(
        child: Text(
          widget.fallbackEmoji,
          style: const TextStyle(fontSize: 24),
        ),
      );
    }

    if (widget.icons.length == 1) {
      return _buildIcon(widget.icons.first);
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: _buildIcon(widget.icons[_currentIndex]),
    );
  }

  Widget _buildIcon(_ClusterIcon icon) {
    if (icon.iconPath.isNotEmpty) {
      return Image.asset(
        icon.iconPath,
        fit: BoxFit.cover,
        width: 56,
        height: 56,
        errorBuilder: (_, __, ___) => Center(
          child: Text(icon.emoji, style: const TextStyle(fontSize: 24)),
        ),
      );
    }

    return Center(
      child: Text(icon.emoji, style: const TextStyle(fontSize: 24)),
    );
  }
}



