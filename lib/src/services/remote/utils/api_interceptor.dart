import 'dart:developer';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/generated/l10n.dart';
import 'package:letshare/src/services/firebase/messaging_service.dart';
import 'package:letshare/src/services/remote/auth_services.dart';
import 'package:letshare/src/services/remote/code_error.dart';
import 'package:letshare/src/services/remote/response/auth_response.dart';
import 'package:letshare/src/utils/locator.dart';

class ApiInterceptor extends Interceptor {
  final Dio dio;
  final AuthServices? authServices;

  ApiInterceptor({required this.dio, required this.authServices});

  @override
  void onRequest(options, RequestInterceptorHandler handler) async {
    final prefs = locator<SharedPrefs>();
    final localeCode = prefs.locale ?? AppConstants.defaultLang;
    final isRefreshRequest = options.path.contains('/auth/refresh');

    if (kDebugMode) {
      log('[Authorization]: ${prefs.accessToken}');
    }

    // ❌ NOT using access token for refresh request
    if (!isRefreshRequest && (prefs.accessToken?.isNotEmpty ?? false)) {
      options.headers['Authorization'] = 'Bearer ${prefs.accessToken}';
      options.headers['x-language'] = localeCode;
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final prefs = locator<SharedPrefs>();
    final localeCode = prefs.locale ?? AppConstants.defaultLang;
    final response = err.response;

    final result = await Connectivity().checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          error: err,
          message: S.current.messageErrorNoInternetConnection,
        ),
      );
    }

    if (response?.statusCode == accessTokenIsInvalid) {
      if (response?.data['message'] == tokenExpired) {
        final retryHeader = err.requestOptions.headers['retry'];
        final hasRetried = retryHeader != null && retryHeader is bool;
        if (hasRetried || (prefs.refreshToken?.isEmpty ?? true)) {
          prefs.removeSession();
          locator<MessagingService>().deleteDeviceToken;
          locator<AppRouter>().pushAndPopUntil(
            SigninRoute(),
            predicate: (_) => false,
          );
          return handler.reject(err);
        }

        try {
          final body = {'token': prefs.refreshToken};
          final authResponse = await authServices?.refreshToken(body);
          if (authResponse?.success ?? false) {
            final data = authResponse?.data ?? AuthResponse();
            prefs.accessToken = data.accessToken;
            prefs.appUser = data.user;
            prefs.refreshToken = data.refreshToken;

            final newOptions = Options(
              method: err.requestOptions.method,
              headers: {
                ...err.requestOptions.headers,
                'Authorization': 'Bearer ${prefs.accessToken}',
                'retry': true,
                'x-language': localeCode,
              },
            );

            final retryResponse = await dio.request(
              err.requestOptions.uri.toString(),
              options: newOptions,
              data: err.requestOptions.data,
              queryParameters: err.requestOptions.queryParameters,
            );

            return handler.resolve(retryResponse);
          }
        } catch (error) {
          // Handle the error if needed
        }
      }
      prefs.removeSession();
      locator<MessagingService>().deleteDeviceToken;
      locator<AppRouter>().pushAndPopUntil(
        SigninRoute(),
        predicate: (_) => false,
      );
      return handler.reject(err);
    }

    if (response?.statusCode == internalServerError) {
      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          error: err,
          message: S.current.messageErrorInternalServerError,
        ),
      );
    }

    final rawData = response?.data;
    String? message;

    if (rawData is Map<String, dynamic>) {
      final rawMessage = rawData['message'];
      if (rawMessage is List && rawMessage.isNotEmpty) {
        message = rawMessage.firstOrNull;
      } else if (rawMessage is String) {
        message = rawMessage;
      }
    }

    if (message != null && message.isNotEmpty) {
      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          error: err,
          message: message.toLang ?? S.current.messageErrorProcessingFailed,
        ),
      );
    }

    return handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: err,
        message: S.current.messageErrorProcessingFailed,
        type: DioExceptionType.unknown,
      ),
    );
  }
}
