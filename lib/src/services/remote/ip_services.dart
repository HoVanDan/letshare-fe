import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'ip_services.g.dart';

@RestApi()
abstract class IPServices {
  factory IPServices(
    Dio dio, {
    String baseUrl,
    ParseErrorLogger errorLogger,
  }) = _IPServices;

  /// *
  /// * GET Country Code
  /// *
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @GET('/json')
  Future<dynamic> getCountryCode();
}
