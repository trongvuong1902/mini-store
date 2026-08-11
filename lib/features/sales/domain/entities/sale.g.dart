// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Sale _$SaleFromJson(Map<String, dynamic> json) => _Sale(
  id: (json['id'] as num?)?.toInt() ?? 0,
  productId: (json['productId'] as num).toInt(),
  batchId: (json['batchId'] as num?)?.toInt(),
  productName: json['productName'] as String,
  barcode: json['barcode'] as String? ?? '',
  imageFileName: json['imageFileName'] as String?,
  buyPrice: (json['buyPrice'] as num).toDouble(),
  sellPrice: (json['sellPrice'] as num).toDouble(),
  quantity: (json['quantity'] as num).toInt(),
  soldAt: DateTime.parse(json['soldAt'] as String),
);

Map<String, dynamic> _$SaleToJson(_Sale instance) => <String, dynamic>{
  'id': instance.id,
  'productId': instance.productId,
  'batchId': instance.batchId,
  'productName': instance.productName,
  'barcode': instance.barcode,
  'imageFileName': instance.imageFileName,
  'buyPrice': instance.buyPrice,
  'sellPrice': instance.sellPrice,
  'quantity': instance.quantity,
  'soldAt': instance.soldAt.toIso8601String(),
};
