import 'package:json_annotation/json_annotation.dart';

part 'auth_body.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class AuthBody {
  @JsonKey(name: 'email')
  String? email;

  @JsonKey(name: 'otp')
  String? otp;

  @JsonKey(name: 'password')
  String? password;

  @JsonKey(name: 'profile')
  ProfileBody? profile;

  AuthBody();

  factory AuthBody.fromJson(Map<String, dynamic> json) =>
      _$AuthBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AuthBodyToJson(this);
}

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class ProfileBody {
  @JsonKey(name: 'firstName')
  String? firstName;

  @JsonKey(name: 'dateOfBirth')
  String? dateOfBirth;

  @JsonKey(name: 'avatarUrl')
  String? avatarUrl;

  @JsonKey(name: 'languageCode')
  String? languageCode;

  @JsonKey(name: 'country')
  String? country;

  @JsonKey(name: 'city')
  String? city;

  @JsonKey(name: 'postalAddress')
  String? postalAddress;

  ProfileBody();

  factory ProfileBody.fromJson(Map<String, dynamic> json) =>
      _$ProfileBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileBodyToJson(this);
}
