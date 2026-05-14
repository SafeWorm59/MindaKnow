import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'app/theme/app_theme.dart';
import 'app/navigation/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Try anonymous sign-in for data persistence (optional)
  // If anonymous auth fails, user will need to sign in with email/password
  try {
    await FirebaseAuth.instance.signInAnonymously();
  } catch (e) {
    // Anonymous auth not enabled or failed - continue without it
    // Users can still sign in with email/password on the sign-in screen
    debugPrint('Anonymous auth skipped: $e');
  }
  
  runApp(const MindaKnowApp());
}

class MindaKnowApp extends StatelessWidget {
  const MindaKnowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MindaKnow',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
