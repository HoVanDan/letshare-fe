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

  /// UI Spacing Constants
  static const double horizontalPadding = 16.0;
  static const double verticalPadding = 16.0;
  static const double cardPadding = 16.0;
  static const double itemSpacing = 12.0;
  static const double sectionSpacing = 24.0;
  static const double largeSectionSpacing = 32.0;
  static const double xlargeSectionSpacing = 40.0;

  /// Bottom Sheet Constants
  static const double bottomSheetTopPosition = 55.0;
  static const double bottomSheetShadowPosition = 45.0;
  static const double bottomSheetShadowHeight = 94.0;
  static const double bottomSheetBorderRadius = 15.0;
  static const double bottomSheetHeaderHeight = 60.0;
  static const double closeButtonSize = 32.0;
}
