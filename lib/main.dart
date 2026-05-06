import 'package:flutter/material.dart';
import 'app/theme/app_theme.dart';
import 'app/navigation/app_router.dart';

void main() {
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
