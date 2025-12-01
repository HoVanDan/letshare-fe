import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:letshare/src/models/common_model.dart';
import 'response/base_response.dart';

part 'common_services.g.dart';

@RestApi()
abstract class CommonServices {
  factory CommonServices(
    Dio dio, {
    String baseUrl,
    ParseErrorLogger errorLogger,
  }) = _CommonServices;

  /// *
  /// * POST upload file
  /// *
  /// * @MultiPart
  /// * @Part() required File avatar
  /// *
  /// * @Returns Future<BaseResponse<dynamic>>
  /// *
  @POST('/files/upload')
  @MultiPart()
  Future<BaseResponse<CommonModel>> postFile(
    @Part(name: "file") List<MultipartFile> file,
  );

  /// *
  /// * GET presigned url
  /// *
  /// * @Query('prefix') String prefix
  /// * @Query('file_type') String fileType
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @GET('api/storage/presigned-url')
  Future<BaseResponse<dynamic>> getPresignedUrl({
    @Query('prefix') String? prefix,
    @Query('file_type') String? fileType,
  });
}
