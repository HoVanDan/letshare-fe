import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:letshare/src/services/remote/response/auth_body.dart';
import 'package:letshare/src/services/remote/response/auth_response.dart';
import 'response/base_response.dart';

part 'auth_services.g.dart';

@RestApi()
abstract class AuthServices {
  factory AuthServices(
    Dio dio, {
    String baseUrl,
    ParseErrorLogger? errorLogger,
  }) = _AuthServices;

  /// *
  /// * POST Signin
  /// *
  /// * @Body Map<String, dynamic> body {email: String, password: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/auth/login')
  Future<BaseResponse<AuthResponse>> signin(@Body() Map<String, dynamic> body);


  /// *
  /// * POST VerifyCode
  /// *
  /// * @Body Map<String, dynamic> body {email: String, code: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/auth/verify-email')
  Future<BaseResponse<AuthResponse>> verifyCode(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * POST Signup
  /// *
  /// * @Body AuthBody body
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/auth/signup')
  Future<BaseResponse<AuthResponse>> signup(@Body() AuthBody body);


  /// *
  /// * POST Send Email Verification
  /// *
  /// * @Body Map<String, dynamic> body {email: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/auth/send-email-verification')
  Future<BaseResponse<dynamic>> sendEmailVerification(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * POST Forgot Password
  /// *
  /// * @Body Map<String, dynamic> body {email: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/auth/send-password-reset')
  Future<BaseResponse<dynamic>> forgotPassword(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * POST Verify OTP for Reset Password
  /// *
  /// * @Body Map<String, dynamic> body {email: String, code: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/auth/verify-otp-for-password-reset')
  Future<BaseResponse<dynamic>> verifyOtpResetPassword(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * POST Reset Password
  /// *
  /// * @Body Map<String, dynamic> body {email: String, code: String, newPassword: String, confirmPassword: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/auth/reset-password')
  Future<BaseResponse<dynamic>> resetPassword(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * PATCH Change Password
  /// *
  /// * @Body Map<String, dynamic> body {newPassword: String, currentPassword: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @PATCH('/me/password')
  Future<BaseResponse<dynamic>> changePassword(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * DELETE Account
  /// *
  /// * @Body Map<String, dynamic> body {password: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @DELETE('/me')
  Future<BaseResponse<dynamic>> deleteAccount(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * POST refresh token
  /// *
  /// * @Body Map<String, dynamic> body {refreshToken: String}
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @POST('accounts/refreshtoken')
  Future<BaseResponse<AuthResponse>> refreshToken(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * POST logout
  /// *
  /// * @returns Future<BaseResponse<dynamic>>
  @POST('/auth/logout')
  Future<BaseResponse<dynamic>> logout();
}
