import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/user_data_service.dart';
import '../app/widgets/app_shell.dart';
import '../app/theme/app_theme.dart';

class QuizzesScreen extends StatefulWidget {
  const QuizzesScreen({super.key});

  @override
  State<QuizzesScreen> createState() => _QuizzesScreenState();
}

class _QuizzesScreenState extends State<QuizzesScreen> with TickerProviderStateMixin {
  late PageController _pageController;
  int _selectedIndex = 0;
  String? _confirmId;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  final List<Map<String, dynamic>> _quizCategories = [
    {
      'id': 'moro',
      'title': 'Moro Quiz',
      'subtitle': 'Test your knowledge of Moro tribes',
      'color': 'jalapeno',
      'icon': '🕌',
    },
    {
      'id': 'lumad',
      'title': 'Lumad Quiz',
      'subtitle': 'Explore Lumad traditions',
      'color': 'lumad',
      'icon': '🔺',
    },
    {
      'id': 'general',
      'title': 'General Quiz',
      'subtitle': 'Mindanao culture mix',
      'color': 'maroon',
      'icon': '🌟',
    },
  ];

  UserData? _user;
  bool _loadingUser = true;

  static const int MAX_SCORE = 50;

  // Real scores pulled from UserDataService — empty on first open (no data yet)
  Map<String, int> _bestScores = {};
  Map<String, int> _lastScores = {};

  int get _totalQuizRuns => _user?.quizzesCompleted.length ?? 0;

  int get _overallProgress {
    final completed = _user?.quizzesCompleted.length ?? 0;
    return (completed * 10).clamp(0, 100);
  }

  int get _overallBest {
    if (_bestScores.isEmpty) return 0;
    return _bestScores.values.reduce((a, b) => a > b ? a : b);
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.78, initialPage: 0);
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );
    _fadeController.forward();
    _scaleController.forward();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = await UserDataService.loadUserData();
    if (mounted) {
      setState(() {
        _user = user;
        _loadingUser = false;
        // Load best scores from stored scores
        _bestScores = Map<String, int>.from(user.quizScores);
        // Last scores = same as best (we only track best per quiz)
        _lastScores = Map<String, int>.from(user.quizScores);
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  Gradient _getGradientForColor(String color) {
    switch (color) {
      case 'jalapeno':
        return AppTheme.jalapenovGradient;
      case 'lumad':
        return AppTheme.lumadGradient;
      default:
        return AppTheme.maroonGradient;
    }
  }

  void _showConfirmDialog(Map<String, dynamic> quiz) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.quiz, color: AppTheme.primary),
            const SizedBox(width: 12),
            Text(quiz['title'], style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ready for 60-second challenge?', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            Text('5 activities • 1 random tribe', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.mutedForeground)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.push('/quiz/${quiz['id']}');
              setState(() => _confirmId = null);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary),
            child: const Text('Start Quiz'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final active = _quizCategories[_selectedIndex];
    final bestForActive = _bestScores[active['id']] ?? 0;
    final lastForActive = _lastScores[active['id']] ?? 0;
    final overallBest = _overallBest;
    final overallProgress = _overallProgress;

    return AppShell(
      title: 'Quizzes',
      showBottomNav: true,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pick a Challenge',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Swipe to explore quiz categories',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Carousel
              SizedBox(
                height: 280,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() => _selectedIndex = index);
                  },
                  itemCount: _quizCategories.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == _selectedIndex;
                    final quiz = _quizCategories[index];

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      transform: Matrix4.identity()..scale(isSelected ? 1.0 : 0.9),
                      child: Opacity(
                        opacity: isSelected ? 1.0 : 0.6,
                        child: GestureDetector(
                          onTap: () {
                            _scaleController.forward(from: 0.0);
                            _showConfirmDialog(quiz);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: _getGradientForColor(quiz['color']),
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [AppTheme.tribalShadow],
                            ),
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                        colors: [Colors.black.withValues(alpha: 0.5), Colors.transparent],
                                      ),
                                      borderRadius: BorderRadius.circular(28),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(alpha: 0.2),
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              'Tap to Start',
                                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                                color: Colors.white,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                          Text(quiz['icon'], style: const TextStyle(fontSize: 48)),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            quiz['title'],
                                            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                              color: Colors.white,
                                              fontSize: 28,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            quiz['subtitle'],
                                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              color: Colors.white.withValues(alpha: 0.95),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '5 activities · 60s timer',
                                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                              color: Colors.white.withValues(alpha: 0.8),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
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
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_quizCategories.length, (i) {
                  final isActive = i == _selectedIndex;
                  return GestureDetector(
                    onTap: () => _pageController.animateToPage(i, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 32 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.primary : AppTheme.mutedForeground.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),

              // Stats
              Text(
                'Your Stats',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppTheme.foreground,
                ),
              ),
              const SizedBox(height: 12),

              // Overall Progress
              _buildStatCard(
                context,
                icon: Icons.trending_up,
                title: 'Overall Quiz Progress',
                value: overallProgress == 0 ? '—' : '$overallProgress%',
                showProgress: true,
                progressValue: overallProgress / 100,
                description: 'Quizzes completed out of 10 total',
              ),
              const SizedBox(height: 12),

              // Grid Stats
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      icon: Icons.emoji_events,
                      title: 'Highest Score',
                      value: overallBest == 0 ? '—' : '$overallBest',
                      subtitle: overallBest == 0 ? '' : 'out of $MAX_SCORE',
                      iconColor: AppTheme.gold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      icon: Icons.school,
                      title: 'Quizzes Taken',
                      value: _totalQuizRuns == 0 ? '—' : '$_totalQuizRuns',
                      subtitle: _totalQuizRuns == 0 ? '' : 'runs completed',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Active Category Records
              _buildCategoryRecords(
                context,
                active: active,
                bestScore: bestForActive,
                lastScore: lastForActive,
              ),
              const SizedBox(height: 12),

              // Challenge Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primary.withValues(alpha: 0.05), AppTheme.gold.withValues(alpha: 0.05)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.primary.withValues(alpha: 0.2), width: 2),
                  boxShadow: [AppTheme.cardShadow],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.timer, color: AppTheme.primary, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '60-Second Challenge',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.foreground,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '5 activities · 1 random tribe each',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.mutedForeground,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    String? subtitle,
    String? description,
    bool showProgress = false,
    double progressValue = 0,
    Color? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border, width: 2),
        boxShadow: [AppTheme.cardShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!showProgress)
            Icon(icon, color: iconColor ?? AppTheme.primary, size: 24)
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, color: AppTheme.primary, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          if (!showProgress) const SizedBox(height: 8),
          if (!showProgress)
            Text(
              title,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.mutedForeground,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
          if (!showProgress) const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w900,
              color: AppTheme.primary,
              fontSize: subtitle == null ? null : 20,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.mutedForeground,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (showProgress) ...[
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progressValue,
              backgroundColor: AppTheme.muted,
              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
            ),
            const SizedBox(height: 8),
            Text(
              description ?? '',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.mutedForeground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCategoryRecords(
    BuildContext context, {
    required Map<String, dynamic> active,
    required int bestScore,
    required int lastScore,
  }) {
    final masteryPercent = bestScore > 0 ? ((bestScore / MAX_SCORE) * 100).round() : 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border, width: 2),
        boxShadow: [AppTheme.cardShadow],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.sports_score, color: AppTheme.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                '${active['title']} · Records',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Best',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppTheme.mutedForeground,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Text(
                        bestScore == 0 ? '—' : '$bestScore',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Last',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppTheme.mutedForeground,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Text(
                        lastScore == 0 ? '—' : '$lastScore',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Mastery',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.mutedForeground,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    bestScore == 0 ? '—' : '$masteryPercent%',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.mutedForeground,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: bestScore > 0 ? bestScore / MAX_SCORE : 0.0,
                backgroundColor: AppTheme.muted,
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
