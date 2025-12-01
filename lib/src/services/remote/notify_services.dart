import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:letshare/src/models/notify_model.dart';
import 'response/base_response.dart';

part 'notify_services.g.dart';

@RestApi()
abstract class NotifyService {
  factory NotifyService(
    Dio dio, {
    String baseUrl,
    ParseErrorLogger errorLogger,
  }) = _NotifyService;

  /// *
  /// * GET Notifications
  /// *
  /// * @Query('page') int page = 1
  /// * @Query('per_page') int pageSize = 12
  /// * @Query('search') String search
  /// * @returns Future<BaseResponse<PostModel>>
  /// *
  @GET('api/s')
  Future<BaseResponse<List<NotifyModel>>> getNotifications({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
  });

  /// *
  /// * POST Mark Notifications as Read
  /// *
  /// * @Path("id") String id
  /// * @returns Future<BaseResponse<dynamic>>
  /// *
  @PATCH('api/notifications/{id}/mark-as-read')
  Future<BaseResponse<dynamic>> markAsRead(@Path("id") String id);
}
