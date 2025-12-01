import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/foundation.dart';
import 'package:letshare/src/services/remote/api_client.dart';
import 'package:letshare/src/utils/locator.dart';
import 'package:mime/mime.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

enum ErrorPickFile { maxFileCount, maxFileSize, maxPhotoCount }

class StorageS3Uploader {
  StorageS3Uploader._internal();

  factory StorageS3Uploader() => _instance;
  static final StorageS3Uploader _instance = StorageS3Uploader._internal();

  final api = locator<ApiClient>();

  /// Get presignedurl
  Future<Map<String, dynamic>> getPresignedUrl({
    String? prefix,
    String? fileType,
  }) async {
    try {
      final response = await api.commonServices?.getPresignedUrl(
        prefix: prefix,
        fileType: fileType,
      );

      if (response?.success ?? false) {
        return response?.data as Map<String, dynamic>;
      } else {
        throw ('Error get presigned url');
      }
    } catch (e) {
      throw ('Error get presigned url $e');
    }
  }

  // Upload File
  Future<bool> sendFile({
    required String url,
    required File file,
    required Function(double progress) onSendProgress,
  }) async {
    Dio dio = Dio();
    dio.options.connectTimeout = const Duration(seconds: 50);
    dio.options.receiveTimeout = const Duration(seconds: 30);
    dio.options.sendTimeout = const Duration(seconds: 60);
    dio.options.headers['Content-Type'] = 'application/json';
    // header x-amz-acl
    dio.options.headers['x-amz-acl'] = 'public-read';

    dio.interceptors.add(PrettyDioLogger(
      responseHeader: true,
      requestHeader: true,
      requestBody: true,
      request: true,
    ));

    dio.interceptors.add(RetryInterceptor(
      dio: dio,
      logPrint: (message) {
        if (kDebugMode) {
          print("RetryInterceptor: $message");
        }
      },
    ));

    try {
      final length = await file.length();
      final response = await dio.put(
        url,
        data: file.openRead(),
        options: Options(
          headers: {
            Headers.contentLengthHeader: length,
            Headers.contentTypeHeader: lookupMimeType(file.path),
          },
        ),
        onSendProgress: (sentBytes, totalBytes) {
          double progressPercent = sentBytes / totalBytes * 100;
          if (kDebugMode) {
            print("Upload $progressPercent %");
          }
          onSendProgress(progressPercent);
        },
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print('File uploaded successfully');
        }
        return true;
      } else {
        if (kDebugMode) {
          print('File upload failed');
        }
        return false;
      }
    } catch (e) {
      if (kDebugMode) {
        print('File upload failed $e');
      }
      return false;
    }
  }
}
