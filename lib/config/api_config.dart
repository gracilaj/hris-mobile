/// Base URL for CodeIgniter 4 API (no trailing slash).
/// Override with --dart-define=API_BASE=http://10.0.2.2/hris-backend/public/api/v1
class ApiConfig {
  static String get baseUrl {
    const fromEnv = String.fromEnvironment(
      'API_BASE',
      defaultValue: '',
    );
    if (fromEnv.isNotEmpty) {
      return fromEnv.replaceAll(RegExp(r'/$'), '');
    }
    // Android emulator → host machine
    const defaultDev = 'http://10.0.2.2/hris-backend/public/api/v1';
    return defaultDev;
  }
}
