import 'package:json_annotation/json_annotation.dart';
import 'package:letshare/src/utils/enum.dart';

part 'subscription_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class SubscriptionModel {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'userId')
  int? userId;

  @JsonKey(name: 'productId')
  String? productId;

  @JsonKey(name: 'status')
  SubscriptionStatus? status;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'subTitle')
  String? subTitle;

  @JsonKey(name: 'description')
  String? description;

  @JsonKey(name: 'price')
  double? price;

  @JsonKey(name: 'unit')
  String? unit;

  @JsonKey(name: 'currency_code')
  String? currencyCode;

  @JsonKey(name: 'sale_off')
  String? saleOff;


  @JsonKey(includeFromJson: false)
  bool isSelected = false;

  SubscriptionModel();

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionModelToJson(this);
}
