import '../utils/app_logger.dart';

class BaseConfig {
  const BaseConfig._();

  static const String appName = 'StrongBody';

  static const String environment = String.fromEnvironment(
    'ENV',
    defaultValue: 'dev',
  );

  static bool get isProduction => environment == 'prod';

  static String get baseUrl {
    switch (environment) {
      case 'dev':
        return 'https://api-dev.strongbody.vn';
      case 'qa':
        return 'https://api-qa.strongbody.vn';
      case 'stg':
        return 'https://api-stg.strongbody.vn';
      case 'prod':
        return 'https://api.strongbody.vn';
      default:
        return 'https://api.strongbody.vn';
    }
  }

  static void printConfig() {
    AppLogger.i('Environment: $environment');
    AppLogger.i('Base URL: $baseUrl');
  }
}
