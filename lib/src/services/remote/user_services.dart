import 'package:letshare/src/models/app_user_model.dart';
import 'package:letshare/src/models/onboarding_model.dart';
import 'package:letshare/src/models/profile_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'response/base_response.dart';

part 'user_services.g.dart';

@RestApi()
abstract class UserServices {
  factory UserServices(
    Dio dio, {
    String baseUrl,
    ParseErrorLogger errorLogger,
  }) = _UserServices;

  /// *
  /// * GET user me
  /// *
  /// * @Returns Future<BaseResponse<dynamic>>
  /// *
  @GET('/me')
  Future<BaseResponse<AppUserModel>> getUserMe();

  /// *
  /// * PATCH update user
  /// *
  /// * @Body AppUserModel body
  /// * @Returns Future<BaseResponse<AppUserModel>>
  /// *
  @PATCH('/me/profile')
  Future<BaseResponse<AppUserModel>> updateUser(@Body() ProfileModel body);

  /// *
  /// * DELETE delete account
  /// *
  /// * @Body Map<String, dynamic> body
  /// * @Returns Future<BaseResponse<dynamic>>
  /// *
  @DELETE('api/users/delete-account')
  Future<BaseResponse<dynamic>> deleteAccount(
    @Body() Map<String, dynamic> body,
  );

  /// *
  /// * PATCH onboard user
  /// *
  /// * @Body AppUserBody body
  /// * @Returns Future<BaseResponse<dynamic>>
  /// *
  @PATCH('/onboarding/me')
  Future<BaseResponse<dynamic>> onboardUser(@Body() OnboardingModel body);

  /// *
  /// * GET onboard user
  /// * @Returns Future<BaseResponse<dynamic>>
  /// *
  @GET('/onboarding/me')
  Future<BaseResponse<OnboardingModel>> getOnboardUser();
}
