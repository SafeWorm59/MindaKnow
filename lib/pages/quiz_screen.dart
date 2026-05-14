import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/theme/app_theme.dart';
import '_qa_activity.dart';
import '_matching_activity.dart';
import '_wordpick_activity.dart';
import '../../data/user_data_service.dart';
import '../../data/tribe_data.dart';

class QuizScreen extends StatefulWidget {
  final String category;
  const QuizScreen({super.key, required this.category});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  int step = 0;
  int score = 0;
  int time = 60;
  bool answered = false;
  bool finished = false;
  Map<String, dynamic>? result;
  Map<String, dynamic>? currentQuestion; // cached per step
  Timer? _timer;

  Map<String, int> _quizStats = {
    'quizzes': 0,
    'overall': 0,
  };
  int _completedQuizzes = 0;

  late List<String> tribePool;
  late List<String> activityTribes;

  final List<String> activities = ['qa', 'qa', 'matching', 'wordpick', 'qa'];

  Color get _themeColor {
    switch (widget.category) {
      case 'moro':
        return AppTheme.jalapeno;
      case 'lumad':
        return AppTheme.lumadBright;
      default:
        return AppTheme.primary;
    }
  }

  @override
  void initState() {
    super.initState();
    _initTribes();
    _shuffleAndPickTribes();
    _loadQuizStats();
    _startTimer();
  }

  Future<void> _loadQuizStats() async {
    final userData = await UserDataService.loadUserData();
    final progress = await UserDataService.getProgress();
    if (!mounted) return;
    setState(() {
      _completedQuizzes = userData.quizzesCompleted.length;
      _quizStats = progress;
    });
  }

  void _shuffleAndPickTribes() {
    final shuffled = List<String>.from(tribePool)..shuffle(math.Random());
    activityTribes = shuffled.take(5).toList();
  }

  void _initTribes() {
    switch (widget.category) {
      case 'moro':
        tribePool = [
          'maranao', 'maguindanao', 'tausug', 'yakan', 'sama', 'badjao',
        ];
        break;
      case 'lumad':
        tribePool = [
          'higaonon', 'tboli', 'bukidnon', 'bagobo-tagabawa', 'mandaya',
        ];
        break;
      default:
        tribePool = [
          'maranao', 'higaonon', 'tboli', 'tausug', 'bukidnon',
        ];
        break;
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        if (time > 0) {
          setState(() => time--);
        } else {
          _finish();
        }
      }
    });
  }

  // ---------- Dynamic Question Generation ----------
  // Each tribe now generates all 3 activity types from its live data

  Map<String, dynamic> _generateQAQuestion(TribeData t) {
    // Only use single-word greeting keys to keep question clear
    final singleWordKeys = ['Hello', 'Thank you', 'Goodbye'];
    final validEntries = t.greetings.entries
        .where((e) => singleWordKeys.contains(e.key) && e.value.isNotEmpty)
        .toList()
      ..shuffle(math.Random());

    if (validEntries.isEmpty) {
      return {
        'question': 'How do you say "Hello" in ${t.name}?',
        'options': ['Salam', 'Merci', 'Adios', 'Ciao'],
        'correct': 'Salam',
      };
    }

    final correct = validEntries.first;
    // Build options: correct + other greetings from the pool (any length)
    final otherValues = t.greetings.values
        .where((v) => v != correct.value && v.isNotEmpty)
        .toList()
      ..shuffle(math.Random());
    final allOptions = [correct.value, ...otherValues.take(3)];
    allOptions.shuffle(math.Random());
    return {
      'question': 'How do you say "${correct.key}" in ${t.name}?',
      'options': allOptions.take(4).toList(),
      'correct': correct.value,
    };
  }

  Map<String, dynamic> _generateMatchingQuestion(TribeData t) {
    // Use all greetings as pairs for matching (English key → local value)
    final entries = t.greetings.entries
        .where((e) => e.value.isNotEmpty)
        .toList()
      ..shuffle(math.Random());
    final pairs = entries.take(4).map((e) => {
      'english': _englishFromGreetingKey(e.key),
      'local': e.value,
    }).toList();
    return {'pairs': pairs};
  }

  Map<String, dynamic> _generateWordPickQuestion(TribeData t) {
    // Pick 4 native words from greetings values as correct, add English as distractors
    final nativeWords = t.greetings.values
        .where((w) => w.trim().isNotEmpty)
        .take(4)
        .toList()..shuffle(math.Random());
    final englishDistractors = ['House', 'Water', 'Tree', 'Fire', 'Food', 'Sky', 'Moon', 'Stone'];
    englishDistractors.shuffle(math.Random());
    final words = [...nativeWords, ...englishDistractors.take(12 - nativeWords.length)]..shuffle(math.Random());
    return {
      'words': words,
      'correct': nativeWords,
    };
  }

  String _englishFromGreetingKey(String key) {
    // Map greeting keys to clean English labels for matching display
    const map = {
      'Hello': 'Hello',
      'Good morning': 'Good morning',
      'Good afternoon': 'Good afternoon',
      'Good evening': 'Good evening',
      'How are you?': 'How are you?',
      "I'm fine": "I'm fine",
      'Thank you': 'Thank you',
      'Long time no see': 'Long time no see',
      "What's your name?": "What's your name?",
      'My name is': 'My name is',
      'Goodbye': 'Goodbye',
    };
    return map[key] ?? key;
  }
  // ----------------------------------------------

  void _finish([int extra = 0]) async {
    _timer?.cancel();
    final finalScore = score + extra;
    await UserDataService.completeQuiz('quiz-${widget.category}');
    await UserDataService.saveQuizScore('quiz-${widget.category}', finalScore);
    await _loadQuizStats();
    if (mounted) {
      setState(() {
        finished = true;
        result = {'score': finalScore};
      });
    }
  }

  void next(int points) {
    score += points;
    answered = false;
    if (step + 1 >= activities.length) {
      _finish();
    } else {
      setState(() {
        step++;
        currentQuestion = null; // clear cache so next question generates fresh
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit Quiz'),
        content: const Text('Are you sure you want to leave? You may lose your progress.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              final router = GoRouter.of(context);
              if (router.canPop()) {
                router.pop();
              } else {
                context.go('/quizzes');
              }
            },
            child: const Text('Leave'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tribeId = activityTribes[step];
    final activity = activities[step];
    if (finished && result != null) {
      return Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          title: const Text('Quiz Complete'),
          backgroundColor: _themeColor,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _showExitDialog,
          ),
        ),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.emoji_events,
                  size: 80,
                  color: AppTheme.gold,
                ),
                const SizedBox(height: 20),
                Text(
                  'Your Score',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  '${result!['score']}',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  'out of 50',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  'Quizzes completed: $_completedQuizzes',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () => context.go('/quizzes'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _themeColor,
                        foregroundColor: Colors.white,
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [Icon(Icons.home), Text(' Quizzes')],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => setState(() {
                        step = 0;
                        score = 0;
                        time = 60;
                        finished = false;
                        currentQuestion = null;
                        _shuffleAndPickTribes();
                        _startTimer();
                      }),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _themeColor,
                        foregroundColor: Colors.white,
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [Icon(Icons.refresh), Text(' Try Again')],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    return FutureBuilder<TribeData>(
      future: getTribeData(tribeId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: AppTheme.background,
            appBar: AppBar(
              title: Text('${widget.category.toUpperCase()} Quiz'),
              backgroundColor: _themeColor,
              foregroundColor: Colors.white,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _showExitDialog,
              ),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final tribeData = snapshot.data!;

        // Generate question once when step changes
        if (currentQuestion == null) {
          if (activity == 'qa') {
            currentQuestion = _generateQAQuestion(tribeData);
          } else if (activity == 'matching') {
            currentQuestion = _generateMatchingQuestion(tribeData);
          } else if (activity == 'wordpick') {
            currentQuestion = _generateWordPickQuestion(tribeData);
          }
        }

        return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('${widget.category.toUpperCase()} Quiz'),
        backgroundColor: _themeColor,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _showExitDialog,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
                            // Header: Personal Best & Timer & Score
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 100,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBackground,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.emoji_events, size: 18, color: AppTheme.gold),
                          const SizedBox(height: 4),
                          Text(
                            _completedQuizzes == 0 ? '—' : '$_completedQuizzes',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Best',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 9),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 100,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppTheme.goldGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.timer, size: 18, color: Colors.white),
                          const SizedBox(height: 4),
                          Text(
                            '${(time ~/ 60).toString().padLeft(2, '0')}:${(time % 60).toString().padLeft(2, '0')}',
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          Text(
                            'Timer',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 9, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 100,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star, size: 18, color: AppTheme.primary),
                          const SizedBox(height: 4),
                          Text(
                            '$score',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Score',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 9),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Tribe
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.cardBackground,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.primary.withValues(alpha: 0.2)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: AppTheme.goldGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          tribeData.emoji,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Tribe',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.mutedForeground,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          tribeData.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: () {
                  switch (activity) {
                    case 'matching':
                      return MatchingActivity(
                        key: ValueKey(step),
                        onAnswer: next,
                        answered: answered,
                        setAnswered: (b) => setState(() => answered = b),
                        themeColor: _themeColor,
                        question: currentQuestion,
                      );
                    case 'wordpick':
                      return WordPickActivity(
                        key: ValueKey(step),
                        onAnswer: next,
                        setAnswered: (b) => setState(() => answered = b),
                        themeColor: _themeColor,
                        question: currentQuestion,
                      );
                    default:
                      return QAActivity(
                        key: ValueKey(step),
                        onAnswer: next,
                        answered: answered,
                        setAnswered: (b) => setState(() => answered = b),
                        themeColor: _themeColor,
                        question: currentQuestion,
                      );
                  }
                }(),
              ),
            ],
          ),
        ),
      ),
        );
      },
    );
  }
}
