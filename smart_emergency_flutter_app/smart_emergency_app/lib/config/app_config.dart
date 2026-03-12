// lib/config/app_config.dart
class AppConfig {
  // Firebase Collection
  static const String reportsCollection = 'Reports';

  // Emergency Numbers (Egypt-based example)
  static const Map<String, String> emergencyNumbers = {
    'Medical': '123',
    'Police': '122',
    'Fire': '180',
    'Other': '16000',
  };

  // Emergency Colors
  static const Map<String, int> emergencyColors = {
    'Medical': 0xFFE53935,
    'Police': 0xFF1E88E5,
    'Fire': 0xFFFF6D00,
    'Other': 0xFF6D4C41,
  };

  // Google Maps API Key - Replace with your key
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  // App Theme Colors
  static const int primaryColor = 0xFFE53935;
  static const int backgroundColor = 0xFF0A0A0F;
  static const int surfaceColor = 0xFF12121A;
  static const int cardColor = 0xFF1A1A27;
}
