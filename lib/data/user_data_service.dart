import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

// User data keys
class UserKeys {
  static const String userName = 'user_name';
  static const String ethnicity = 'ethnicity';
  static const String tribesVisited = 'tribes_visited';
  static const String clustersVisited = 'clusters_visited';
  static const String quizzesCompleted = 'quizzes_completed';
  static const String languagesLearned = 'languages_learned';
  static const String favoriteTribe = 'favorite_tribe';
  static const String firstVisit = 'first_visit';
  static const String quizScores = 'quiz_scores';
}

// User data model
class UserData {
  final String userName;
  final String ethnicity;
  final List<String> tribesVisited;
  final List<String> clustersVisited;
  final List<String> quizzesCompleted;
  final List<String> languagesLearned;
  final String? favoriteTribe;
  final bool firstVisit;
  // quizId -> score
  final Map<String, int> quizScores;

  UserData({
    this.userName = 'Guest',
    this.ethnicity = '',
    this.tribesVisited = const [],
    this.clustersVisited = const [],
    this.quizzesCompleted = const [],
    this.languagesLearned = const [],
    this.favoriteTribe,
    this.firstVisit = true,
    this.quizScores = const {},
  });

  UserData copyWith({
    String? userName,
    String? ethnicity,
    List<String>? tribesVisited,
    List<String>? clustersVisited,
    List<String>? quizzesCompleted,
    List<String>? languagesLearned,
    String? favoriteTribe,
    bool? firstVisit,
    Map<String, int>? quizScores,
  }) {
    return UserData(
      userName: userName ?? this.userName,
      ethnicity: ethnicity ?? this.ethnicity,
      tribesVisited: tribesVisited ?? this.tribesVisited,
      clustersVisited: clustersVisited ?? this.clustersVisited,
      quizzesCompleted: quizzesCompleted ?? this.quizzesCompleted,
      languagesLearned: languagesLearned ?? this.languagesLearned,
      favoriteTribe: favoriteTribe ?? this.favoriteTribe,
      firstVisit: firstVisit ?? this.firstVisit,
      quizScores: quizScores ?? this.quizScores,
    );
  }

  Map<String, dynamic> toJson() => {
        'userName': userName,
        'ethnicity': ethnicity,
        'tribesVisited': tribesVisited,
        'clustersVisited': clustersVisited,
        'quizzesCompleted': quizzesCompleted,
        'languagesLearned': languagesLearned,
        'favoriteTribe': favoriteTribe,
        'firstVisit': firstVisit,
        'quizScores': quizScores,
      };

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        userName: json['userName'] ?? 'Guest',
        ethnicity: json['ethnicity'] ?? '',
        tribesVisited: List<String>.from(json['tribesVisited'] ?? []),
        clustersVisited: List<String>.from(json['clustersVisited'] ?? []),
        quizzesCompleted: List<String>.from(json['quizzesCompleted'] ?? []),
        languagesLearned: List<String>.from(json['languagesLearned'] ?? []),
        favoriteTribe: json['favoriteTribe'],
        firstVisit: json['firstVisit'] ?? true,
        quizScores: (json['quizScores'] as Map<String, dynamic>?)?.map(
              (k, v) => MapEntry(k, (v as num).toInt()),
            ) ??
            {},
      );
}

// User data service
class UserDataService {
  static SharedPreferences? _prefs;

  static Future<SharedPreferences> get prefs async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // Load user data
  static Future<UserData> loadUserData() async {
    final p = await prefs;
    
    // Try to load from JSON string
    final jsonStr = p.getString('user_data');
    if (jsonStr != null) {
      try {
        final json = jsonDecode(jsonStr);
        return UserData.fromJson(json);
      } catch (e) {
        // If parsing fails, return default
        return UserData();
      }
    }
    
    // Otherwise load individual fields
    return UserData(
      userName: p.getString(UserKeys.userName) ?? 'Guest',
      ethnicity: p.getString(UserKeys.ethnicity) ?? '',
      tribesVisited: p.getStringList(UserKeys.tribesVisited) ?? [],
      clustersVisited: p.getStringList(UserKeys.clustersVisited) ?? [],
      quizzesCompleted: p.getStringList(UserKeys.quizzesCompleted) ?? [],
      languagesLearned: p.getStringList(UserKeys.languagesLearned) ?? [],
      favoriteTribe: p.getString(UserKeys.favoriteTribe),
      firstVisit: p.getBool(UserKeys.firstVisit) ?? true,
    );
  }

  // Save user data
  static Future<void> saveUserData(UserData data) async {
    final p = await prefs;
    
    // Save as JSON string for efficiency
    await p.setString('user_data', jsonEncode(data.toJson()));
    
    // Also save individual fields for quick access
    await p.setString(UserKeys.userName, data.userName);
    await p.setString(UserKeys.ethnicity, data.ethnicity);
    await p.setStringList(UserKeys.tribesVisited, data.tribesVisited);
    await p.setStringList(UserKeys.clustersVisited, data.clustersVisited);
    await p.setStringList(UserKeys.quizzesCompleted, data.quizzesCompleted);
    await p.setStringList(UserKeys.languagesLearned, data.languagesLearned);
    if (data.favoriteTribe != null) {
      await p.setString(UserKeys.favoriteTribe, data.favoriteTribe!);
    }
    await p.setBool(UserKeys.firstVisit, data.firstVisit);
  }

  // Update user name
  static Future<void> updateUserName(String name) async {
    final data = await loadUserData();
    await saveUserData(data.copyWith(userName: name));
  }

  // Update ethnicity
  static Future<void> updateEthnicity(String ethnicity) async {
    final data = await loadUserData();
    await saveUserData(data.copyWith(ethnicity: ethnicity));
  }

  // Mark tribe as visited
  static Future<void> visitTribe(String tribeId) async {
    final data = await loadUserData();
    if (!data.tribesVisited.contains(tribeId)) {
      final newList = List<String>.from(data.tribesVisited)..add(tribeId);
      await saveUserData(data.copyWith(tribesVisited: newList));
    }
  }

  // Mark cluster as visited
  static Future<void> visitCluster(String clusterId) async {
    final data = await loadUserData();
    if (!data.clustersVisited.contains(clusterId)) {
      final newList = List<String>.from(data.clustersVisited)..add(clusterId);
      await saveUserData(data.copyWith(clustersVisited: newList));
    }
  }

  // Mark quiz as completed
  static Future<void> completeQuiz(String quizId) async {
    final data = await loadUserData();
    if (!data.quizzesCompleted.contains(quizId)) {
      final newList = List<String>.from(data.quizzesCompleted)..add(quizId);
      await saveUserData(data.copyWith(quizzesCompleted: newList));
    }
  }

  // Save a quiz score (best score per quizId)
  static Future<void> saveQuizScore(String quizId, int score) async {
    final data = await loadUserData();
    final updatedScores = Map<String, int>.from(data.quizScores);
    final existing = updatedScores[quizId] ?? 0;
    if (score > existing) {
      updatedScores[quizId] = score;
    }
    await saveUserData(data.copyWith(quizScores: updatedScores));
  }

  // Mark language as learned
  static Future<void> learnLanguage(String languageId) async {
    final data = await loadUserData();
    if (!data.languagesLearned.contains(languageId)) {
      final newList = List<String>.from(data.languagesLearned)..add(languageId);
      await saveUserData(data.copyWith(languagesLearned: newList));
    }
  }

  // Set favorite tribe
  static Future<void> setFavoriteTribe(String tribeId) async {
    final data = await loadUserData();
    await saveUserData(data.copyWith(favoriteTribe: tribeId));
  }

  // Calculate progress percentages
  static Future<Map<String, int>> getProgress() async {
    final data = await loadUserData();
    
    // Total counts (approximate)
    const totalTribes = 34; // 12 Moro + 22 Lumad
    const totalClusters = 13; // 7 Moro + 6 Lumad
    const totalQuizzes = 10; // Approximate
    const totalLanguages = 5; // Approximate
    
    final tribesProgress = ((data.tribesVisited.length / totalTribes) * 100).round();
    final clustersProgress = ((data.clustersVisited.length / totalClusters) * 100).round();
    final quizzesProgress = ((data.quizzesCompleted.length / totalQuizzes) * 100).round();
    final languagesProgress = ((data.languagesLearned.length / totalLanguages) * 100).round();
    
    // Overall is average of all
    final overallProgress = ((tribesProgress + clustersProgress + quizzesProgress + languagesProgress) / 4).round();
    
    return {
      'overall': overallProgress.clamp(0, 100),
      'tribes': tribesProgress.clamp(0, 100),
      'clusters': clustersProgress.clamp(0, 100),
      'quizzes': quizzesProgress.clamp(0, 100),
      'languages': languagesProgress.clamp(0, 100),
    };
  }

  // Clear all data (logout)
  static Future<void> clearData() async {
    final p = await prefs;
    await p.clear();
  }
}
