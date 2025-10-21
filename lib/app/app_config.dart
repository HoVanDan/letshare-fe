enum Flavor { dev, stg, prod }

class AppConfig {
  String appName = '';
  String baseUrl = '';
  String baseSocketUrl = '';
  String revenueCatApiKey = '';
  Flavor flavor = Flavor.dev;
  bool showDebugBanner = true;

  AppConfig(
    this.appName,
    this.baseUrl,
    this.baseSocketUrl,
    this.revenueCatApiKey,
    this.flavor, {
    required this.showDebugBanner,
  });

  factory AppConfig.create({
    String appName = '',
    String baseUrl = '',
    String baseSocketUrl = '',
    String revenueCatApiKey = '',
    Flavor flavor = Flavor.dev,
    bool showDebugBanner = true,
  }) =>
      shared = AppConfig(
        appName,
        baseUrl,
        baseSocketUrl,
        revenueCatApiKey,
        flavor,
        showDebugBanner: showDebugBanner,
      );

  static AppConfig shared = AppConfig.create();
}
