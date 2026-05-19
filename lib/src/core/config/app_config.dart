enum AppEnvironment { local, development, staging, production }

class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.appName,
  });

  final AppEnvironment environment;
  final Uri apiBaseUrl;
  final String appName;

  bool get isProduction => environment == AppEnvironment.production;
}
