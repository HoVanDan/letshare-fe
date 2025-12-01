import 'package:dio/dio.dart';

/// Mock Interceptor để bypass API calls khi dev UI
/// Set USE_MOCK = true để bật mock, false để gọi API thật
class MockInterceptor extends Interceptor {
  // TODO: Set về false khi có backend thật
  static const bool USE_MOCK = true;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!USE_MOCK) {
      // Nếu không dùng mock, tiếp tục request bình thường
      return super.onRequest(options, handler);
    }

    // Mock delay để giả lập network
    Future.delayed(const Duration(milliseconds: 800), () {
      // Mock response cho từng endpoint
      if (options.path.contains('/auth/login')) {
        _mockLogin(options, handler);
      } else if (options.path.contains('/auth/signup')) {
        _mockSignup(options, handler);
      } else if (options.path.contains('/auth/verify-email')) {
        _mockVerifyEmail(options, handler);
      } else if (options.path.contains('/auth/send-email-verification')) {
        _mockSendEmailVerification(options, handler);
      } else if (options.path.contains('/auth/send-password-reset')) {
        _mockForgotPassword(options, handler);
      } else if (options.path.contains('/me')) {
        _mockGetUserMe(options, handler);
      } else if (options.path.contains('/auth/refresh')) {
        _mockRefreshToken(options, handler);
      } else {
        // Nếu endpoint chưa được mock, trả về success mặc định
        _mockDefaultSuccess(options, handler);
      }
    });
  }

  /// Mock Login
  void _mockLogin(RequestOptions options, RequestInterceptorHandler handler) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'message': 'Login successful',
          'data': {
            'accessToken':
                'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
            'refreshToken':
                'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
            'user': {
              'id': 'mock_user_id_1',
              'email': options.data['email'] ?? 'test@example.com',
              'isEmailVerified': true, // Set false để test OTP flow
              'profile': {
                'firstName': 'Mock',
                'lastName': 'User',
                'avatarUrl': 'https://i.pravatar.cc/300',
                'languageCode': 'en',
                'country': 'Vietnam',
                'city': 'Ho Chi Minh',
              },
            },
          },
        },
      ),
    );
  }

  /// Mock Signup
  void _mockSignup(RequestOptions options, RequestInterceptorHandler handler) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'message': 'Signup successful',
          'data': {
            'accessToken':
                'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
            'refreshToken':
                'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
            'user': {
              'id': 'mock_user_id_new',
              'email': options.data['email'] ?? 'newuser@example.com',
              'isEmailVerified': false, // Mới đăng ký chưa verify
              'profile': {
                'firstName': options.data['profile']?['firstName'] ?? 'New',
                'lastName': 'User',
                'avatarUrl': null,
                'languageCode': 'en',
              },
            },
          },
        },
      ),
    );
  }

  /// Mock Verify Email/OTP
  void _mockVerifyEmail(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'message': 'Email verified successfully',
          'data': {
            'accessToken': 'mock_access_token_verified',
            'refreshToken': 'mock_refresh_token_verified',
            'user': {
              'id': 'mock_user_id_1',
              'email': options.data['email'],
              'isEmailVerified': true,
              'profile': {
                'firstName': 'Verified',
                'lastName': 'User',
                'avatarUrl': 'https://i.pravatar.cc/300',
              },
            },
          },
        },
      ),
    );
  }

  /// Mock Send Email Verification
  void _mockSendEmailVerification(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'message': 'Verification code sent to your email',
        },
      ),
    );
  }

  /// Mock Forgot Password
  void _mockForgotPassword(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'message': 'Password reset code sent to your email',
        },
      ),
    );
  }

  /// Mock Get User Me
  void _mockGetUserMe(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'data': {
            'id': 'mock_user_id_1',
            'email': 'mockuser@example.com',
            'isEmailVerified': true,
            'profile': {
              'firstName': 'Mock',
              'lastName': 'User',
              'avatarUrl': 'https://i.pravatar.cc/300',
              'languageCode': 'en',
              'country': 'Vietnam',
              'city': 'Ho Chi Minh',
              'bio': 'Mock user for testing UI',
            },
          },
        },
      ),
    );
  }

  /// Mock Refresh Token
  void _mockRefreshToken(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'data': {
            'accessToken':
                'mock_access_token_refreshed_${DateTime.now().millisecondsSinceEpoch}',
            'refreshToken':
                'mock_refresh_token_refreshed_${DateTime.now().millisecondsSinceEpoch}',
            'user': {
              'id': 'mock_user_id_1',
              'email': 'mockuser@example.com',
              'isEmailVerified': true,
              'profile': {
                'firstName': 'Mock',
                'lastName': 'User',
                'avatarUrl': 'https://i.pravatar.cc/300',
              },
            },
          },
        },
      ),
    );
  }

  /// Mock default success cho các endpoint chưa implement
  void _mockDefaultSuccess(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    handler.resolve(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'message': 'Mock response for ${options.path}',
          'data': {},
        },
      ),
    );
  }

  // Nếu muốn mock error, có thể dùng:
  // void _mockError(RequestOptions options, RequestInterceptorHandler handler) {
  //   handler.reject(
  //     DioException(
  //       requestOptions: options,
  //       response: Response(
  //         requestOptions: options,
  //         statusCode: 400,
  //         data: {
  //           'success': false,
  //           'message': 'Mock error message',
  //         },
  //       ),
  //     ),
  //   );
  // }
}
