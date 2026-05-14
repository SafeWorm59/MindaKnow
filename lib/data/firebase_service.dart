import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/user_data_service.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign in with email and password
  Future<UserCredential> signInWithEmailPassword(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Create account with email and password
  Future<UserCredential> createAccountWithEmailPassword(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Save user data to Firestore
  Future<void> saveUserDataToFirestore(UserData data) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .set(data.toJson(), SetOptions(merge: true));
  }

  // Load user data from Firestore
  Future<UserData?> loadUserDataFromFirestore() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (doc.exists) {
      return UserData.fromJson(doc.data() as Map<String, dynamic>);
    }
    return null;
  }

  // Sync local user data with Firestore (bidirectional)
  Future<void> syncUserData() async {
    final user = _auth.currentUser;
    if (user == null) return;

    // Get local data
    final localData = await UserDataService.loadUserData();
    
    // Get remote data
    final remoteData = await loadUserDataFromFirestore();
    
    // If no remote data exists, save local data to Firestore
    if (remoteData == null) {
      await saveUserDataToFirestore(localData);
      return;
    }
    
    // If local data is newer (has more recent updates), save it to Firestore
    // For simplicity, we'll use a lastUpdated timestamp or just merge
    // In a real app, you'd want a more sophisticated conflict resolution
    
    // Merge the data (Firestore version takes precedence for safety)
    final mergedData = remoteData.copyWith(
      userName: localData.userName.isNotEmpty ? localData.userName : remoteData.userName,
      ethnicity: localData.ethnicity.isNotEmpty ? localData.ethnicity : remoteData.ethnicity,
      tribesVisited: [...remoteData.tribesVisited, ...localData.tribesVisited]
          .toSet()
          .toList(),
      clustersVisited: [...remoteData.clustersVisited, ...localData.clustersVisited]
          .toSet()
          .toList(),
      quizzesCompleted: [...remoteData.quizzesCompleted, ...localData.quizzesCompleted]
          .toSet()
          .toList(),
      languagesLearned: [...remoteData.languagesLearned, ...localData.languagesLearned]
          .toSet()
          .toList(),
      favoriteTribe: localData.favoriteTribe ?? remoteData.favoriteTribe,
      firstVisit: localData.firstVisit || remoteData.firstVisit,
      quizScores: {...remoteData.quizScores, ...localData.quizScores},
    );
    
    // Save merged data to both local and Firestore
    await UserDataService.saveUserData(mergedData);
    await saveUserDataToFirestore(mergedData);
  }

   // Listen to real-time updates from Firestore
   Stream<UserData?> listenToUserData() {
     final user = _auth.currentUser;
     if (user == null) return const Stream.empty();

     return _firestore
         .collection('users')
         .doc(user.uid)
         .snapshots()
         .map((doc) {
           if (doc.exists) {
             return UserData.fromJson(doc.data() as Map<String, dynamic>);
           }
           return null;
         });
   }

   // Delete user data from Firestore
   Future<void> deleteUserData() async {
     final user = _auth.currentUser;
     if (user == null) return;
     await _firestore.collection('users').doc(user.uid).delete();
   }
 }