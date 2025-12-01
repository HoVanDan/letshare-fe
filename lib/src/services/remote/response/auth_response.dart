import 'package:json_annotation/json_annotation.dart';
import 'package:letshare/src/models/app_user_model.dart';

part 'auth_response.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class AuthResponse {
  @JsonKey(name: 'accessToken')
  String? accessToken;

  @JsonKey(name: 'refreshToken')
  String? refreshToken;

  @JsonKey(name: 'user')
  AppUserModel? user;

  AuthResponse();

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}
