import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class AppBaseUrl {
  static String baseUrl = _getBaseUrl(envKey: 'BASE_URL');
  static String socketUrl = _getBaseUrl(envKey: 'BASE_SOCKET_URL');

  static String revenueCatApiKey =
      Platform.isIOS
          ? _getBaseUrl(envKey: 'REVENUECAT_KEY_IOS')
          : _getBaseUrl(envKey: 'REVENUECAT_KEY_ANDROID');

  static const String _errorUrl = 'error-base-url/';

  static String _getBaseUrl({required String envKey}) =>
      dotenv.env[envKey] ?? _errorUrl;
}
