// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) =>
    SubscriptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..userId = (json['userId'] as num?)?.toInt()
      ..productId = json['productId'] as String?
      ..status = $enumDecodeNullable(
        _$SubscriptionStatusEnumMap,
        json['status'],
      )
      ..title = json['title'] as String?
      ..subTitle = json['subTitle'] as String?
      ..description = json['description'] as String?
      ..price = (json['price'] as num?)?.toDouble()
      ..unit = json['unit'] as String?
      ..currencyCode = json['currency_code'] as String?
      ..saleOff = json['sale_off'] as String?;

Map<String, dynamic> _$SubscriptionModelToJson(SubscriptionModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.userId case final value?) 'userId': value,
      if (instance.productId case final value?) 'productId': value,
      if (_$SubscriptionStatusEnumMap[instance.status] case final value?)
        'status': value,
      if (instance.title case final value?) 'title': value,
      if (instance.subTitle case final value?) 'subTitle': value,
      if (instance.description case final value?) 'description': value,
      if (instance.price case final value?) 'price': value,
      if (instance.unit case final value?) 'unit': value,
      if (instance.currencyCode case final value?) 'currency_code': value,
      if (instance.saleOff case final value?) 'sale_off': value,
    };

const _$SubscriptionStatusEnumMap = {
  SubscriptionStatus.inactive: 'inactive',
  SubscriptionStatus.active: 'active',
  SubscriptionStatus.expired: 'expired',
};
