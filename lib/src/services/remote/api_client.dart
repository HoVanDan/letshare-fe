import 'dart:developer';
import 'dart:io';

import 'package:letshare/src/services/remote/user_services.dart';
import 'package:dio/io.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:dio/dio.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:letshare/src/services/remote/ip_services.dart';
import 'package:letshare/src/services/remote/utils/api_interceptor.dart';
import 'package:letshare/src/services/remote/utils/mock_interceptor.dart';

import 'auth_services.dart';
import 'common_services.dart';
import 'notify_services.dart';

enum DioType {
  // request to another possible instance (localhost)
  startupCheckAnotherInstance(100),
  discovery(2000),
  // assuming someone sends a large file over several days
  longLiving(30 * 24 * 60 * 60 * 1000);

  const DioType(this.timeout);

  final int timeout;
}

class ApiClient {
  final dio = Dio();

  AuthServices? authServices;
  UserServices? userServices;
  CommonServices? commonServices;
  NotifyService? notifyService;
  IPServices? ipServices;

  ApiClient() {
    dio.options.connectTimeout = const Duration(seconds: 50);
    dio.options.receiveTimeout = const Duration(seconds: 30);
    dio.options.sendTimeout = const Duration(seconds: 30);
    dio.options.headers['Content-Type'] = 'application/json';

    // TODO: MOCK INTERCEPTOR - Thêm interceptor này để bypass API
    // Set MockInterceptor.USE_MOCK = false trong file mock_interceptor.dart khi có backend thật
    dio.interceptors.add(MockInterceptor());

    dio.interceptors.add(
      PrettyDioLogger(
        responseHeader: true,
        requestHeader: true,
        requestBody: true,
        request: true,
      ),
    );

    dio.interceptors.add(
      RetryInterceptor(
        dio: dio,
        retries: 1,
        logPrint: (message) {
          log('[Logger 💋] $message');
        },
      ),
    );

    try {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient();
        client.badCertificateCallback = (cert, String host, int port) => true;
        return client;
      };
    } catch (val) {
      log('Error: $val');
    }

    ipServices = IPServices(dio, baseUrl: AppConstants.baseIP);
    authServices = AuthServices(dio, baseUrl: AppConstants.baseURL);
    userServices = UserServices(dio, baseUrl: AppConstants.baseURL);
    commonServices = CommonServices(dio, baseUrl: AppConstants.baseURL);
    notifyService = NotifyService(dio, baseUrl: AppConstants.baseURL);

    /// Interceptor for authentication
    ///
    dio.interceptors.add(ApiInterceptor(dio: dio, authServices: authServices));
  }
}
