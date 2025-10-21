import 'package:json_annotation/json_annotation.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:letshare/src/utils/utils.dart';

part 'profile_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class ProfileModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'firstName')
  String? firstName;

  @JsonKey(
    name: 'dateOfBirth',
    fromJson: Utilities.fromJsonDate,
    toJson: Utilities.toJsonDate,
  )
  DateTime? dateOfBirth;

  @JsonKey(name: 'avatarUrl')
  String? avatarUrl;

  @JsonKey(name: 'languageCode')
  String? languageCode;

  @JsonKey(name: 'isPrivate')
  bool? isPrivate;

  @JsonKey(name: 'country')
  String? country;

  @JsonKey(name: 'city')
  String? city;

  @JsonKey(name: 'postalAddress')
  String? postalAddress;

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get getBirthDate {
    return dateOfBirth?.dateToString(format: 'dd/MM/yyyy') ?? '-';
  }

  ProfileModel();

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);
}
