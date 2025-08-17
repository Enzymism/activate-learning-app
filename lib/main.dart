// lib/main.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

// Providers
import 'package:activate_learning_app/features/auth/auth_provider.dart';
import 'package:activate_learning_app/services/category_service.dart';
import 'package:activate_learning_app/services/enrollment_service.dart';

// Routes
import 'package:activate_learning_app/core/utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  AppRoutes.initialize();
  
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Enable only in debug mode
      builder: (context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => CategoryService()),
          ChangeNotifierProvider(create: (_) => EnrollmentService()),
        ],
        child: MaterialApp.router(
          routerConfig: AppRoutes.router,
          debugShowCheckedModeBanner: false,
          title: 'Activate Learning',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF02569B),
            ),
            useMaterial3: true,
          ),
        ),
      ),
    ),
  );
}