/// Global application configuration and environment settings.
class AppConfig {
  AppConfig._();

  /// Default API base URL (can be configured via --dart-define in production)
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.tally.hexbase.in/api/v1',
  );

  /// Salt used for deterministic password hashing in local SQLite demo mode.
  /// NOTE: In a production environment connected to a real backend, passwords must
  /// be sent securely over TLS/HTTPS and hashed server-side (e.g. bcrypt/Argon2).
  static const String authSalt = String.fromEnvironment(
    'AUTH_SALT',
    defaultValue: 'hexbase_tally_salt_v1',
  );

  /// Local SQLite database filename (customize per project)
  static const String databaseName = 'tally_hexbase.db';

  /// Network timeout configuration
  static const Duration apiTimeout = Duration(seconds: 15);
}
