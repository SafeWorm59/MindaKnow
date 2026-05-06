import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/widgets/app_shell.dart';
import '../data/user_data_service.dart';
import '../app/theme/app_theme.dart';

class ClusterDetailScreen extends StatefulWidget {
  final String clusterId;

  const ClusterDetailScreen({super.key, required this.clusterId});

  @override
  State<ClusterDetailScreen> createState() => _ClusterDetailScreenState();
}

class _ClusterDetailScreenState extends State<ClusterDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await UserDataService.visitCluster(widget.clusterId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final clusterData = {
      // MORO CLUSTERS
      'danaw-cluster': {
        'name': 'Danaw Cluster',
        'notable': 'Lake-dwelling people known for fishing and trade',
        'group': 'moro',
        'emoji': '🎣',
        'tribes': [
          {'id': 'maranao', 'name': 'Maranao', 'notable': 'Lake people, kulintang music'},
          {'id': 'maguindanao', 'name': 'Maguindanao', 'notable': 'Textile weavers, okir art'},
          {'id': 'iranun', 'name': 'Iranun (Ilanun)', 'notable': 'Sea traders, boat builders'},
        ]
      },
      'tausug-cluster': {
        'name': 'Tausug Cluster',
        'notable': 'Sea-faring people of the Sulu Archipelago',
        'group': 'moro',
        'emoji': '⛵',
        'tribes': [
          {'id': 'tausug', 'name': 'Tausug', 'notable': 'Warriors, pearl divers'},
        ]
      },
      'sama-bajaw-cluster': {
        'name': 'Sama–Bajaw Cluster',
        'notable': 'Sea nomads of the southern islands',
        'group': 'moro',
        'emoji': '🚤',
        'tribes': [
          {'id': 'sama', 'name': 'Sama', 'notable': 'Sea nomads, boat builders'},
          {'id': 'badjao', 'name': 'Badjao (Sama Dilaut)', 'notable': 'Sea gypsies, diving experts'},
          {'id': 'jamap-mapun', 'name': 'Jamap Mapun', 'notable': 'Island dwellers'},
          {'id': 'yakan', 'name': 'Yakan', 'notable': 'Weavers, mat makers'},
        ]
      },
      'kalagan-cluster': {
        'name': 'Kalagan Cluster',
        'notable': 'Coastal dwellers of Davao Gulf',
        'group': 'moro',
        'emoji': '🏖️',
        'tribes': [
          {'id': 'kagan', 'name': 'Kagan', 'notable': 'Coastal traders'},
        ]
      },
      'sangir-cluster': {
        'name': 'Sangir Cluster',
        'notable': 'Volcanic island dwellers',
        'group': 'moro',
        'emoji': '🌋',
        'tribes': [
          {'id': 'sangil', 'name': 'Sangil', 'notable': 'Volcanic island settlers'},
        ]
      },
      'subanen-cluster': {
        'name': 'Subanen Cluster',
        'notable': 'Highland farmers of Zamboanga',
        'group': 'moro',
        'emoji': '🌾',
        'tribes': [
          {'id': 'kalibugan', 'name': 'Kalibugan', 'notable': 'Coffee growers'},
        ]
      },
      'tagakaulo-cluster': {
        'name': 'Tagakaulo Cluster',
        'notable': 'Inland Kalagan people',
        'group': 'lumad',
        'emoji': '🏞️',
        'tribes': [
          {'id': 'tagakaulo', 'name': 'Tagakaulo', 'notable': 'Inland gatherers'},
        ]
      },
      // LUMAD CLUSTERS
      'manobo-family': {
        'name': 'Manobo Family',
        'notable': 'Indigenous peoples of central Mindanao highlands',
        'group': 'lumad',
        'emoji': '🏔️',
        'tribes': [
          {'id': 'higaonon', 'name': 'Higaonon', 'notable': 'Rainforest dwellers'},
          {'id': 'bukidnon', 'name': 'Bukidnon', 'notable': 'Highland farmers, white horses'},
          {'id': 'matigsalug', 'name': 'Matigsalug', 'notable': 'Manobo branch, hunters'},
          {'id': 'tigwahanon', 'name': 'Tigwahanon', 'notable': 'River people'},
          {'id': 'umayamnon', 'name': 'Umayamnon', 'notable': 'Upper Pulangi dwellers'},
          {'id': 'western-bukidnon', 'name': 'Western Bukidnon Manobo', 'notable': 'Western highland dwellers'},
          {'id': 'talaandig', 'name': 'Talaandig', 'notable': 'Dancing people, rice growers'},
          {'id': 'banwaon', 'name': 'Banwaon (Agusan Manobo)', 'notable': 'Agusan valley dwellers'},
          {'id': 'ata-manobo', 'name': 'Ata Manobo', 'notable': 'Forest dwellers'},
          {'id': 'dulangan-manobo', 'name': 'Dulangan Manobo', 'notable': 'Interior Manobo'},
          {'id': 'arumanen-manobo', 'name': 'Arumanen Manobo', 'notable': 'Rice terrace farmers'},
          {'id': 'kamigin', 'name': 'Kamigin', 'notable': 'Southern Manobo'},
        ]
      },
      'bagobo-family': {
        'name': 'Bagobo Family',
        'notable': 'Painters and weavers of Davao region',
        'group': 'lumad',
        'emoji': '🎨',
        'tribes': [
          {'id': 'bagobo-tagabawa', 'name': 'Bagobo-Tagabawa', 'notable': 'Fire worshippers'},
          {'id': 'bagobo-klata', 'name': 'Bagobo-Klata (Giangan)', 'notable': 'Bladed weapon makers'},
          {'id': 'bagobo-obo', 'name': 'Bagobo-Obo', 'notable': 'River Bagobo'},
        ]
      },
      'mandaya-family': {
        'name': 'Mandaya Family',
        'notable': 'Noble people of eastern Mindanao',
        'group': 'lumad',
        'emoji': '👑',
        'tribes': [
          {'id': 'mandaya', 'name': 'Mandaya', 'notable': 'Noble warriors'},
        ]
      },
      'subanen-family': {
        'name': 'Subanen Family',
        'notable': 'Highland farmers of Zamboanga Peninsula',
        'group': 'lumad',
        'emoji': '🌱',
        'tribes': [
          {'id': 'subanon', 'name': 'Subanon', 'notable': 'Rice farmers, weavers'},
        ]
      },
'bilic-group': {
        'name': r'Bilic Group',
        'notable': r"Blaan, T'boli, and Teduray peoples",
        'group': 'lumad',
        'emoji': '🕊️',
        'tribes': [
          {'id': 'tboli', 'name': r"T'boli (Tagabili)", 'notable': r'Lake dwellers, brass works'},
          {'id': 'blaan', 'name': r"B'laan's", 'notable': r'Lake people, abaca weavers'},
          {'id': 'teduray', 'name': 'Teduray', 'notable': 'Mountain people'},
          {'id': 'lambangian', 'name': 'Lambangian', 'notable': r'River valley dwellers'},
        ]
      },
      'negrito-group': {
        'name': 'Negrito Group',
        'notable': 'First peoples of Mindanao',
        'group': 'lumad',
        'emoji': '🌴',
        'tribes': [
          {'id': 'mamanwa', 'name': 'Mamanwa', 'notable': 'Forest nomads'},
        ]
      },
    };

    final cluster = clusterData[widget.clusterId] ?? {
      'name': 'Unknown Cluster',
      'notable': 'No information available',
      'group': 'moro',
      'emoji': '🏛️',
      'tribes': []
    };

    final isMoro = cluster['group'] == 'moro';
    final tribes = (cluster['tribes'] as List? ?? [])
        .map((t) => {
              'id': t['id'].toString(),
              'name': t['name'].toString(),
              'notable': t['notable'].toString(),
            })
        .toList();

    return AppShell(
      title: cluster['name'].toString(),
      variant: isMoro ? 'jalapeno' : 'lumad',
      pattern: isMoro ? 'floral' : 'diamonds',
      showBack: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            SizedBox(
              width: double.infinity,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                alignment: Alignment.centerLeft,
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
                    isMoro ? 'MORO' : 'LUMAD',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 10,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${cluster['name']}',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: Colors.white,
                          fontSize: 28,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    cluster['notable'].toString(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.9),
                          height: 1.5,
                        ),
                  ),
                ],
              ),
            ),
          ),
            const SizedBox(height: 20),

            // Tribes header
            Text(
              'Tribes (${tribes.length})',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),

            // Tribes list
            ...tribes.map((tribe) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: () => context.push('/tribe/${tribe['id']}'),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.cardBackground,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.border,
                        width: 2,
                      ),
                      boxShadow: [AppTheme.cardShadow],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isMoro
                                  ? AppTheme.jalapeno.withOpacity(0.15)
                                  : AppTheme.lumadBright.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.people_rounded,
                              size: 20,
                              color: isMoro
                                  ? AppTheme.jalapeno
                                  : AppTheme.lumadBright,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tribe['name'] ?? '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  tribe['notable'] ?? '',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: AppTheme.mutedForeground,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
