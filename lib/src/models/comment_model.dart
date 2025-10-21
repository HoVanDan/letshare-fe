import 'package:letshare/src/models/app_user_model.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:letshare/src/utils/utils.dart';
import 'package:json_annotation/json_annotation.dart';

part 'comment_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class CommentModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'userProfile')
  AppUserModel? user;

  @JsonKey(
    name: 'createdAt',
    fromJson: Utilities.fromJsonDate,
    toJson: Utilities.toJsonDate,
  )
  DateTime? createdAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get getCreatedAt {
    return createdAt?.dateToString(format: 'dd/MM/yyyy') ?? '-';
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isLoading = false;

  CommentModel();

  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);

  Map<String, dynamic> toJson() => _$CommentModelToJson(this);
}
