// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: (json['id'] as num?)?.toInt() ?? 0,
  barcode: json['barcode'] as String? ?? '',
  name: json['name'] as String,
  imageFileName: json['imageFileName'] as String?,
  sellPrice: (json['sellPrice'] as num?)?.toDouble(),
  markupPercent: (json['markupPercent'] as num?)?.toDouble(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'barcode': instance.barcode,
  'name': instance.name,
  'imageFileName': instance.imageFileName,
  'sellPrice': instance.sellPrice,
  'markupPercent': instance.markupPercent,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
