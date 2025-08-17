import 'dart:ui';

class Constants {
  // API Configuration
  static const String baseUrl = 'https://api.activatelearning.com';
  static const String authEndpoint = '/auth';
  static const String coursesEndpoint = '/courses';
  static const String lessonsEndpoint = '/lessons';
  static const String progressEndpoint = '/progress';
  static const String profileEndpoint = '/profile';
  static const String settingsEndpoint = '/settings';

  // App Configuration
  static const String appName = 'Activate Learning';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Interactive learning platform for modern education';

  // Theme Configuration
  static const Color primaryColor = Color(0xFF6200EE);
  static const Color secondaryColor = Color(0xFF03DAC6);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color errorColor = Color(0xFFB00020);

  // Storage Keys
  static const String tokenKey = 'token';
  static const String userIdKey = 'userId';
  static const String userKey = 'user';
  static const String themeKey = 'theme';
  static const String languageKey = 'language';

  // Asset Paths
  static const String onboardingImage1 = 'assets/images/onboarding1.png';
  static const String onboardingImage2 = 'assets/images/onboarding2.png';
  static const String onboardingImage3 = 'assets/images/onboarding3.png';
  static const String profilePlaceholder = 'assets/images/profile_placeholder.png';

  // Error Messages
  static const String unauthorized = 'Unauthorized access';
  static const String networkError = 'Network error. Please check your connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String invalidCredentials = 'Invalid email or password';
  static const String emailAlreadyExists = 'Email already registered';
  static const String weakPassword = 'Password must be at least 8 characters';

  // Success Messages
  static const String loginSuccess = 'Login successful';
  static const String registrationSuccess = 'Registration successful';
  static const String profileUpdated = 'Profile updated successfully';
  static const String passwordChanged = 'Password changed successfully';

  // Validation Patterns
  static const String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String passwordPattern = r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9]).{8,}$';
  static const String namePattern = r'^[a-zA-Z\s]{2,50}$';
}