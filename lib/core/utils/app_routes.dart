import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/splash_page.dart';
import '../../pages/onboarding_page.dart';
import '../../pages/login_page.dart';
import '../../pages/signup_page.dart';
// Core pages
import '../../pages/home_page.dart';
import '../../pages/my_learning_page.dart';
import '../../pages/course_catalog_page.dart';
import '../../pages/course_detail_page.dart';
import '../../pages/lesson_page.dart';
import '../../pages/progress_page.dart';
import '../../pages/profile_page.dart';
import '../../pages/settings_page.dart';
import '../../pages/notifications_page.dart';
import '../../pages/support_page.dart';
import '../../pages/categories_page.dart';
import '../../pages/category_detail_page.dart';
import '../../pages/all_courses_page.dart';

class AppRoutes {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
  
  static late final GoRouter router;
  
  static void initialize() {
    router = GoRouter(
      initialLocation: '/splash',
      navigatorKey: _rootNavigatorKey,
      debugLogDiagnostics: true,
      routes: [
        ShellRoute(
          builder: (context, state, child) => child!,
          routes: [
            // Splash Screen
            GoRoute(
              path: '/splash',
              pageBuilder: (context, state) => CustomTransitionPage(
                key: state.pageKey,
                child: const SplashPage(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
              ),
            ),
            
            // Authentication
            GoRoute(
              path: '/onboarding',
              pageBuilder: (context, state) => CustomTransitionPage(
                key: state.pageKey,
                child: const OnboardingPage(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  );
                },
              ),
            ),
            
            // Main App Routes
            GoRoute(
              path: '/login',
              builder: (context, state) => const LoginPage(),
            ),
            GoRoute(
              path: '/signup',
              builder: (context, state) => const SignupPage(),
            ),
            
            // Home
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomePage(),
            ),
            
            // My Learning
            GoRoute(
              path: '/my-learning',
              builder: (context, state) => const MyLearningPage(),
            ),
            
            // Profile
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfilePage(),
            ),
            GoRoute(
              path: '/all-courses',
              builder: (context, state) => const AllCoursesPage(),
            ),
            GoRoute(
              path: '/courses',
              builder: (context, state) => CourseCatalogPage(),
            ),
            GoRoute(
              path: '/lesson/:id',
              builder: (context, state) => LessonPage(
                lessonId: state.pathParameters['id']!,
              ),
            ),
            GoRoute(
              path: '/progress',
              builder: (context, state) => ProgressPage(),
            ),
            GoRoute(
              path: '/settings',
              builder: (context, state) => SettingsPage(),
            ),
            GoRoute(
              path: '/notifications',
              builder: (context, state) => NotificationsPage(),
            ),
            GoRoute(
              path: '/support',
              builder: (context, state) => SupportPage(),
            ),
            GoRoute(
              path: '/categories',
              builder: (context, state) => const CategoriesPage(),
            ),
            GoRoute(
              path: '/category/:id',
              pageBuilder: (context, state) {
                return CustomTransitionPage(
                  key: state.pageKey,
                  child: CategoryDetailPage(
                    categoryId: state.pathParameters['id'] ?? '1',
                  ),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    const begin = Offset(1.0, 0.0);
                    const end = Offset.zero;
                    const curve = Curves.easeInOut;
                    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                    var offsetAnimation = animation.drive(tween);
                    return SlideTransition(position: offsetAnimation, child: child);
                  },
                );
              },
            ),
            GoRoute(
              path: '/course/:id',
              builder: (context, state) => CourseDetailPage(
                courseId: state.pathParameters['id']!,
              ),
            ),
          ],
        ),
      ],
      redirect: (context, state) {
        // If trying to navigate to splash screen after initial load, redirect to home
        if (state.path == '/splash') {
          return '/home';
        }
        return null;
      },
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: ${state.error}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go('/home'),
                child: const Text('Go to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
