import 'package:letshare/app/app_config.dart';

class AppConstants {
  AppConstants._();

  static final String baseURL = AppConfig.shared.baseUrl;
  static final String baseSocketURL = AppConfig.shared.baseSocketUrl;
  static const String baseMapURL = "https://maps.googleapis.com/maps/api";
  static const String basePolicyURL = " ";
  static const String baseIP = "https://ipinfo.io";
  static const String emailSupport = 'LetShare@gmail.com ';

  static const int minLengthPassword = 6;
  static const int minLengthPhone = 9;
  static const int lengthOtp = 4;
  static const int minAge = 1;
  static const int maxAge = 17;

  static const int pageSizeDefault = 12;
  static const int pageSizeMin = 10;
  static const int pageSizeMax = 20;
  static const double distance = 0.2;

  /// Default Locale
  static const defaultLang = 'fr';

  /// Phone Code
  static const String phoneCode = '+33';

  /// Country Code
  static const String countryCode = 'FR';

  /// Name Country
  static const String countryName = 'France';

  /// Example Country
  static const String phoneMask = '0 00 00 00 00 00';

  /// Regex Country
  static const String countryRegex = r'^\d{6,}$';

  /// location lat, lng
  static const double lat = 48.875744;
  static const double lng = 2.359109;
}
