import 'package:go_router/go_router.dart';
import '../../pages/splash_screen.dart';
import '../../pages/onboarding_screen.dart';
import '../../pages/home_screen.dart';
import '../../pages/group_selection_screen.dart';
import '../../pages/cluster_detail_screen.dart';
import '../../pages/tribe_detail_screen.dart';
import '../../pages/quizzes_screen.dart';
import '../../pages/profile_screen.dart';
import '../../pages/quiz_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/moro',
        builder: (context, state) => const GroupSelectionScreen(group: 'moro'),
      ),
      GoRoute(
        path: '/lumad',
        builder: (context, state) => const GroupSelectionScreen(group: 'lumad'),
      ),
      GoRoute(
        path: '/cluster/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ClusterDetailScreen(clusterId: id);
        },
      ),
      GoRoute(
        path: '/tribe/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return TribeDetailScreen(tribeId: id);
        },
      ),
      GoRoute(
        path: '/quizzes',
        builder: (context, state) => const QuizzesScreen(),
      ),
      GoRoute(
        path: '/quiz/:category',
        builder: (context, state) {
          final category = state.pathParameters['category']!;
          return QuizScreen(category: category);
        },
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
}
