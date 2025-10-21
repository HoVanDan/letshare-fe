import 'package:letshare/src/models/app_user_model.dart';
import 'package:letshare/src/models/media_model.dart';
import 'package:letshare/src/utils/utils.dart';
import 'package:json_annotation/json_annotation.dart';

part 'message_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class MessageModel {
  @JsonKey(name: 'roomId')
  String? roomId;

  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'files')
  List<MediaModel>? files;

  @JsonKey(name: 'user')
  AppUserModel? user;

  @JsonKey(name: 'status')
  bool? status;

  @JsonKey(
    name: 'createdDate',
    fromJson: Utilities.fromJsonDate,
    toJson: Utilities.toJsonDate,
  )
  DateTime? createdDate;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isLoading = false;

  MessageModel();

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}
