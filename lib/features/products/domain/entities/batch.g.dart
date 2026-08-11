// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Batch _$BatchFromJson(Map<String, dynamic> json) => _Batch(
  id: (json['id'] as num?)?.toInt() ?? 0,
  productId: (json['productId'] as num).toInt(),
  buyPrice: (json['buyPrice'] as num).toDouble(),
  quantity: (json['quantity'] as num).toInt(),
  inputDate: DateTime.parse(json['inputDate'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$BatchToJson(_Batch instance) => <String, dynamic>{
  'id': instance.id,
  'productId': instance.productId,
  'buyPrice': instance.buyPrice,
  'quantity': instance.quantity,
  'inputDate': instance.inputDate.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
