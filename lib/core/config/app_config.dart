/// URLs for your other repos. Override at build/run time with --dart-define.
///
/// Example (PowerShell):
/// flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
/// (10.0.2.2 is how Android emulator reaches your PC's localhost.)
class AppConfig {
  AppConfig._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8000',
  );

  /// Your ML service (often called only by the backend; keep here if mobile calls it directly.)
  static const String mlBaseUrl = String.fromEnvironment(
    'ML_BASE_URL',
    defaultValue: 'http://localhost:8081',
  );
}
