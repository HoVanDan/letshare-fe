import 'package:json_annotation/json_annotation.dart';

part 'phone_number_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class PhoneNumberModel {
  @JsonKey(name: 'countryCode')
  String? countryCode;

  @JsonKey(name: 'nationalNumber')
  String? nationalNumber;

  PhoneNumberModel();

  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get fullPhone {
    return countryCode != null && nationalNumber != null
        ? '+$countryCode$nationalNumber'
        : null;
  }

  factory PhoneNumberModel.fromJson(Map<String, dynamic> json) =>
      _$PhoneNumberModelFromJson(json);

  Map<String, dynamic> toJson() => _$PhoneNumberModelToJson(this);
}
