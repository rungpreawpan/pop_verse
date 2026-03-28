class EnvConfig {
  static const String _flavor = String.fromEnvironment('FLAVOR', defaultValue: 'staging');

  static bool get isProduction => _flavor == 'prod';
  static bool get isStaging => _flavor == 'staging';

  static String get flavorName => isProduction ? 'Production' : 'Staging';

  // Firebase project IDs
  static String get firebaseProjectId =>
      isProduction ? 'popverse-prod' : 'tpop-application';

  // API base URL
  static String get apiBaseUrl => isProduction
      ? 'https://api.popverse.app'
      : 'https://staging-api.popverse.app';

  static void printEnv() {
    // ignore: avoid_print
    print('[PopVerse] Running in $flavorName environment');
    // ignore: avoid_print
    print('[PopVerse] Firebase Project: $firebaseProjectId');
  }
}
