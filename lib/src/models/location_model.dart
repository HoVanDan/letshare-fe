import 'package:json_annotation/json_annotation.dart';

part 'location_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class LocationModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'placeId')
  String? placeId;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'address')
  String? address;

  @JsonKey(name: 'latitude')
  double? latitude;

  @JsonKey(name: 'longitude')
  double? longitude;

  @JsonKey(name: 'houseNumber')
  String? houseNumber;

  @JsonKey(name: 'street')
  String? street;

  @JsonKey(name: 'postcode')
  String? postcode;

  @JsonKey(name: 'municipality')
  String? municipality;

  @JsonKey(name: 'formattedAddress')
  String? formattedAddress;

  LocationModel();

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}
