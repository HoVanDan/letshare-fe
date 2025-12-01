import 'package:json_annotation/json_annotation.dart';
import 'package:letshare/src/models/profile_model.dart';

part 'app_user_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class AppUserModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'email')
  String? email;

  @JsonKey(name: 'role')
  String? role;

  @JsonKey(name: 'isEmailVerified')
  bool? isEmailVerified;

  @JsonKey(name: 'productId')
  String? productId;

  @JsonKey(name: 'profile')
  ProfileModel? profile;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isPremium {
    return productId?.isNotEmpty ?? false;
  }

  AppUserModel();

  factory AppUserModel.fromJson(Map<String, dynamic> json) =>
      _$AppUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppUserModelToJson(this);
}
