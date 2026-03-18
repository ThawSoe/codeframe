enum AppFlavor { dev, uat, prod }

class FlavorConfig {
  final AppFlavor _flavor;
  final String _baseUrl;
  final String _appName;
  final String _imageBaseUrl;
  final Duration _connectTimeout;
  final Duration _receiveTimeout;

  static late FlavorConfig _instance;

  FlavorConfig._internal({
    required AppFlavor flavor,
    required String baseUrl,
    required String appName,
    required String imageBaseUrl,
    required Duration connectTimeout,
    required Duration receiveTimeout,
  }) : _flavor = flavor,
       _baseUrl = baseUrl,
       _appName = appName,
       _imageBaseUrl = imageBaseUrl,
       _connectTimeout = connectTimeout,
       _receiveTimeout = receiveTimeout;

  static void init(AppFlavor flavor) {
    switch (flavor) {
      case AppFlavor.dev:
        _instance = FlavorConfig._internal(
          flavor: AppFlavor.dev,
          baseUrl: 'https://dev-api.example.com/api/v1',
          appName: 'Customer Coupon DEV',
          imageBaseUrl: 'https://dev-api.example.com/uploads/',
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        );
        break;
      case AppFlavor.uat:
        _instance = FlavorConfig._internal(
          flavor: AppFlavor.uat,
          baseUrl: 'https://uat-api.example.com/api/v1',
          appName: 'Customer Coupon UAT',
          imageBaseUrl: 'https://uat-api.example.com/uploads/',
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        );
        break;
      case AppFlavor.prod:
        _instance = FlavorConfig._internal(
          flavor: AppFlavor.prod,
          baseUrl: 'https://api.example.com/api/v1',
          appName: 'Customer Coupon',
          imageBaseUrl: 'https://api.example.com/uploads/',
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        );
        break;
    }
  }

  static FlavorConfig get instance => _instance;

  // Convenience getters
  static AppFlavor get flavor => _instance._flavor;
  static String get baseUrl => _instance._baseUrl;
  static String get appName => _instance._appName;
  static String get imageBaseUrl => _instance._imageBaseUrl;
  static Duration get connectTimeout => _instance._connectTimeout;
  static Duration get receiveTimeout => _instance._receiveTimeout;

  // Environment checks
  static bool get isProduction => _instance._flavor == AppFlavor.prod;
  static bool get isDevelopment => _instance._flavor == AppFlavor.dev;
  static bool get isUat => _instance._flavor == AppFlavor.uat;
  static bool get enableLogging => !isProduction;

  static String get environmentName {
    switch (_instance._flavor) {
      case AppFlavor.dev:
        return 'DEV';
      case AppFlavor.uat:
        return 'UAT';
      case AppFlavor.prod:
        return 'PROD';
    }
  }
}
