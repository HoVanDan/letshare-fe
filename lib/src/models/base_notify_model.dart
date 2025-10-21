import 'package:letshare/src/utils/utils.dart';
import 'package:json_annotation/json_annotation.dart';

part 'base_notify_model.g.dart';

@JsonSerializable(
  includeIfNull: false,
  explicitToJson: true,
  genericArgumentFactories: true,
)
class BaseNotifyModel<T> {
  @JsonKey(name: 'dateLabel')
  String? dateLabel;

  @JsonKey(
    name: 'date',
    fromJson: Utilities.fromJsonDate,
    toJson: Utilities.toJsonDate,
  )
  DateTime? date;

  @JsonKey(name: 'items', defaultValue: [])
  List<T> items = [];

  BaseNotifyModel();

  factory BaseNotifyModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BaseNotifyModelFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$BaseNotifyModelToJson(this, toJsonT);
}
