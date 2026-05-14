import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/widgets/app_shell.dart';
import '../app/theme/app_theme.dart';
import '../data/user_data_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late UserData _userData = UserData();
  late String _userName = 'Guest';
  late String _selectedEthnicity = '';
  bool _showOnboardingDialog = true;
  Map<String, int> _progress = {
    'overall': 0,
    'tribes': 0,
    'clusters': 0,
    'quizzes': 0,
    'languages': 0,
  };
  List<String> _tribesVisited = [];
  List<String> _clustersVisited = [];
  final TextEditingController _nameController = TextEditingController();
  String? _nameError;
  String? _ethnicityError;

  @override
  void initState() {
    super.initState();
    UserDataService.initializeFirebase();
    _loadUserData();
  }

Future<void> _loadUserData() async {
    final data = await UserDataService.loadUserData();
    final progress = await UserDataService.getProgress();
    setState(() {
      _userData = data;
      _userName = data.userName;
      _selectedEthnicity = data.ethnicity;
      _progress = progress;
      _showOnboardingDialog = data.firstVisit;
      _tribesVisited = data.tribesVisited;
      _clustersVisited = data.clustersVisited;
    });
    if (_showOnboardingDialog) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showProfileDialog();
      });
    }
  }

  // Get tribe name from ID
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
      'tboli': 'T\'boli',
      'blaan': 'B\'laan',
      'teduray': 'Teduray',
      'lambangian': 'Lambangian',
      'mamanwa': 'Mamanwa',
    };
    return tribeNames[tribeId] ?? tribeId;
  }

  // Get most visited tribe
  String _getMostVisitedTribe() {
    if (_tribesVisited.isEmpty) return '—';
    // Count occurrences
    final counts = <String, int>{};
    for (final tribe in _tribesVisited) {
      counts[tribe] = (counts[tribe] ?? 0) + 1;
    }
    // Find most visited
    String? mostVisited;
    int maxCount = 0;
    counts.forEach((tribe, count) {
      if (count > maxCount) {
        maxCount = count;
        mostVisited = tribe;
      }
    });
    return mostVisited != null ? _getTribeName(mostVisited!) : '—';
  }

  // Get favorite tribe
  String _getFavoriteTribe() {
    return _userData.favoriteTribe != null 
        ? _getTribeName(_userData.favoriteTribe!) 
        : '—';
  }

void _showProfileDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          return AlertDialog(
            backgroundColor: AppTheme.cardBackground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(
                color: AppTheme.primary,
                width: 2,
              ),
            ),
            title: Text(
              'Welcome! 👋',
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
                  decoration: InputDecoration(
                    hintText: 'Enter your name',
                    errorText: _nameError,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _nameError != null 
                            ? AppTheme.errorColor 
                            : AppTheme.border,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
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
                      style: TextStyle(
                        color: AppTheme.errorColor,
                        fontSize: 12,
                      ),
                    ),
                  ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ethnicities.map((eth) {
                    final isSelected = _selectedEthnicity == eth['id'];
                    return FilterChip(
                      label: Text(eth['label']!),
                      selected: isSelected,
                      onSelected: (selected) {
                        setDialogState(() {
                          _selectedEthnicity = selected ? eth['id']! : '';
                          if (_ethnicityError != null) {
                            _ethnicityError = null;
                          }
                        });
                      },
                      backgroundColor: AppTheme.muted,
                      selectedColor: AppTheme.primary.withValues(alpha: 0.2),
                      side: BorderSide(
                        color: isSelected
                            ? AppTheme.primary
                            : AppTheme.border,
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
                  
                  // Validate name
                  if (_userName.isEmpty) {
                    setDialogState(() => _nameError = 'Please enter your name');
                    hasError = true;
                  }
                  
                  // Validate ethnicity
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
                    setState(() {
                      _showOnboardingDialog = false;
                      _userData = updated;
                    });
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

  final List<Map<String, String>> ethnicities = [
    {'id': 'moro', 'label': 'Moro', 'color': 'jalapeno'},
    {'id': 'lumad', 'label': 'Lumad', 'color': 'maroon'},
    {'id': 'visayan', 'label': 'Visayan', 'color': 'cerulean'},
    {'id': 'tagalog', 'label': 'Tagalog', 'color': 'gold'},
    {'id': 'ilocano', 'label': 'Ilocano', 'color': 'primary'},
    {'id': 'other', 'label': 'Other', 'color': 'muted'},
  ];

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Profile',
      showBottomNav: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.maroonGradient,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [AppTheme.tribalShadow],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.gold,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      color: AppTheme.primary,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cultural Explorer',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 10,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _userName,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                color: Colors.white,
                                fontSize: 22,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Ethnicity: ${_selectedEthnicity.isNotEmpty ? _selectedEthnicity.toUpperCase() : "—"}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 11,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Progress section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppTheme.border, width: 2),
                boxShadow: [AppTheme.cardShadow],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events_rounded,
                        color: AppTheme.gold,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Progress',
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildProgressItem(
                    context,
                    'Overall',
                    _progress['overall'] ?? 0,
                    Icons.star_rounded,
                    AppTheme.primary,
                  ),
                  const SizedBox(height: 12),
                  _buildProgressItem(
                    context,
                    'Languages (audio)',
                    _progress['languages'] ?? 0,
                    Icons.language_rounded,
                    AppTheme.jalapeno,
                  ),
                  const SizedBox(height: 12),
                  _buildProgressItem(
                    context,
                    'Quizzes',
                    _progress['quizzes'] ?? 0,
                    Icons.book_rounded,
                    AppTheme.gold,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

// Stats grid
            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStatCard(
                  context,
                  'Tribes Visited',
                  _tribesVisited.isEmpty ? 'None yet' : _tribesVisited.length.toString(),
                  AppTheme.jalapenovGradient,
                ),
                _buildStatCard(
                  context,
                  'Clusters Visited',
                  _clustersVisited.isEmpty ? 'None yet' : _clustersVisited.length.toString(),
                  AppTheme.lumadGradient,
                ),
                _buildStatCard(
                  context,
                  'Most Visited Tribe',
                  _getMostVisitedTribe(),
                  AppTheme.goldGradient,
                ),
                _buildStatCard(
                  context,
                  'Favorite Tribe',
                  _getFavoriteTribe(),
                  LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.cerulean,
                      AppTheme.cerulean.withValues(alpha: 0.8),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

// Logout button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: AppTheme.errorColor,
                  side: const BorderSide(
                    color: AppTheme.errorColor,
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 0,
                ),
                onPressed: () async {
                  // Clear all user data
                  await UserDataService.clearData();
                  // Navigate to splash screen
                  if (context.mounted) {
                    context.go('/');
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, color: AppTheme.errorColor),
                    const SizedBox(width: 8),
                    Text(
                      'Log Out',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(
                            color: AppTheme.errorColor,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressItem(
    BuildContext context,
    String label,
    int value,
    IconData icon,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.foreground,
                      ),
                ),
              ],
            ),
            Text(
              '$value%',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.mutedForeground,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value / 100,
            minHeight: 8,
            backgroundColor: AppTheme.muted,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    Gradient gradient,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [AppTheme.cardShadow],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 9,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
