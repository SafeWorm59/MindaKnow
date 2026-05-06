import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/widgets/app_shell.dart';
import '../app/theme/app_theme.dart';

class GroupSelectionScreen extends StatelessWidget {
  final String group;

  const GroupSelectionScreen({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final isMoro = group == 'moro';

    final clusters = isMoro
        ? [
            {
              'id': 'danaw-cluster',
              'name': 'Danaw Cluster',
              'notable': 'Lake-dwelling people known for fishing and trade',
              'emoji': '🎣',
              'tribes': ['Maranao', 'Maguindanao', 'Iranun'],
            },
            {
              'id': 'tausug-cluster',
              'name': 'Tausug Cluster',
              'notable': 'Sea-faring people of the Sulu Archipelago',
              'emoji': '⛵',
              'tribes': ['Tausug'],
            },
            {
              'id': 'sama-bajaw-cluster',
              'name': 'Sama–Bajaw Cluster',
              'notable': 'Sea nomads of the southern islands',
              'emoji': '🚤',
              'tribes': ['Sama', 'Badjao', 'Jamap Mapun', 'Yakan'],
            },
            {
              'id': 'kalagan-cluster',
              'name': 'Kalagan Cluster',
              'notable': 'Coastal dwellers of Davao Gulf',
              'emoji': '🏖️',
              'tribes': ['Kagan'],
            },
            {
              'id': 'sangir-cluster',
              'name': 'Sangir Cluster',
              'notable': 'Volcanic island dwellers',
              'emoji': '🌋',
              'tribes': ['Sangil'],
            },
            {
              'id': 'subanen-cluster',
              'name': 'Subanen Cluster',
              'notable': 'Highland farmers of Zamboanga',
              'emoji': '🌾',
              'tribes': ['Kalibugan'],
            },
          ]
        : [
            {
              'id': 'manobo-family',
              'name': 'Manobo Family',
              'notable': 'Indigenous peoples of central Mindanao highlands',
              'emoji': '🏔️',
              'tribes': [
                'Higaonon',
                'Bukidnon',
                'Matigsalug',
                'Tigwahanon',
                'Umayamnon',
              ],
            },
            {
              'id': 'bagobo-family',
              'name': 'Bagobo Family',
              'notable': 'Painters and weavers of Davao region',
              'emoji': '🎨',
              'tribes': ['Bagobo-Tagabawa', 'Bagobo-Klata', 'Bagobo-Obo'],
            },
            {
              'id': 'mandaya-family',
              'name': 'Mandaya Family',
              'notable': 'Noble people of eastern Mindanao',
              'emoji': '👑',
              'tribes': ['Mandaya'],
            },
            {
              'id': 'subanen-family',
              'name': 'Subanen Family',
              'notable': 'Highland farmers of Zamboanga Peninsula',
              'emoji': '🌱',
              'tribes': ['Subanon'],
            },
            {
              'id': 'bilic-group',
              'name': 'Bilic Group',
              'notable': "Blaan, T'boli, and Teduray peoples",
              'emoji': '🕊️',
              'tribes': ["T'boli", "B'laan", 'Teduray', 'Lambangian'],
            },
            {
              'id': 'negrito-group',
              'name': 'Negrito Group',
              'notable': 'First peoples of Mindanao',
              'emoji': '🌴',
              'tribes': ['Mamanwa'],
            },
            {
              'id': 'tagakaulo-cluster',
              'name': 'Tagakaulo Cluster',
              'notable': 'Inland Kalagan people',
              'emoji': '🏞️',
              'tribes': ['Tagakaulo'],
            },
          ];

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
                      color: Colors.white.withOpacity(0.8),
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
                      color: Colors.white.withOpacity(0.9),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Clusters header
            Text('Clusters', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),

            // Clusters list
            ...clusters.map((cluster) {
              final clusterName = cluster['name'] as String;
              final clusterNotable = cluster['notable'] as String;
              final clusterEmoji = cluster['emoji'] as String;
              final clusterTribes = cluster['tribes'] as List<String>;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GestureDetector(
                  onTap: () => context.push('/cluster/${cluster['id']}'),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.cardBackground,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isMoro
                            ? AppTheme.jalapeno.withOpacity(0.3)
                            : AppTheme.lumadBright.withOpacity(0.3),
                        width: 2,
                      ),
                      boxShadow: [AppTheme.cardShadow],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: isMoro
                                  ? AppTheme.jalapenovGradient
                                  : AppTheme.lumadGradient,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              clusterEmoji,
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  clusterName,
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  clusterNotable,
                                  style: Theme.of(context).textTheme.bodySmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  children: [
                                    ...clusterTribes.take(3).map<Widget>((
                                      tribe,
                                    ) {
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isMoro
                                              ? AppTheme.jalapeno.withOpacity(
                                                  0.15,
                                                )
                                              : AppTheme.lumadBright
                                                    .withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          tribe,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(
                                                fontSize: 9,
                                                color: isMoro
                                                    ? AppTheme.jalapeno
                                                    : AppTheme.lumadBright,
                                              ),
                                        ),
                                      );
                                    }).toList(),
                                    if (clusterTribes.length > 3)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.muted,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          '+${clusterTribes.length - 3}',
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
                            color: isMoro
                                ? AppTheme.jalapeno
                                : AppTheme.lumadBright,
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
