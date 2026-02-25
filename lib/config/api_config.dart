class ApiConfig {
  // ============================================
  // IMPORTANT: Choose the correct configuration
  // ============================================

  // Option 1: Android Emulator (AVD)
  static const String _emulatorUrl = 'http://10.0.2.2:3000/api';

  // Option 2: Physical Device (same WiFi network)
  // Your computer's IP: 192.168.29.115
  static const String _physicalDeviceUrl = 'http://192.168.29.115:3000/api';

  // Option 3: iOS Simulator
  static const String _iosSimulatorUrl = 'http://localhost:3000/api';

  // ============================================
  // CHANGE THIS: Select your platform
  // ============================================
  static const bool _usePhysicalDevice = false;
  static const bool _useIosSimulator = false;

  // Active URL (automatically selected)
  static const String baseUrl = _useIosSimulator
      ? _iosSimulatorUrl
      : _usePhysicalDevice
          ? _physicalDeviceUrl
          : _emulatorUrl;

  // Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String getMe = '/auth/me';
  static const String territories = '/territories';
  static const String nearbyTerritories = '/territories/nearby';
  static const String sessions = '/sessions';
  static const String activeSessions = '/sessions/active';
  static const String products = '/products';
  static const String users = '/users';
  static const String profile = '/users/profile';
  static const String leaderboard = '/users/leaderboard';

  // Headers
  static Map<String, String> headers({String? token}) {
    final Map<String, String> header = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null) {
      header['Authorization'] = 'Bearer $token';
    }

    return header;
  }
}
