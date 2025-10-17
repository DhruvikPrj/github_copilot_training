// Centralized constants used across the app
class ApiEndpoints {
  static const String baseUrl = 'https://example.com/api';
  static const String login = 'https://dummyjson.com/auth/login';
  static const String register = '$baseUrl/register';
  static const String users = '$baseUrl/users';
  static const String reports = '$baseUrl/reports';
}

class AppStrings {
  static const String appTitle = 'MyApp';
  static const String loginRoute = '/login';
  static const String homeRoute = '/home';
  static const String reportRoute = '/report';
}
// Imperfect app-level constants with hardcoded values

const String appName = "MyApp"; // hardcoded
const double defaultPadding = 16.0;
const double defaultMargin = 16.0; // duplicate padding/margin
const String primaryColorHex = "#2196F3"; // hardcoded color
const String secondaryColorHex = "#CCCCCC";
const int defaultTimeout = 30; // seconds
