// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sale.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Sale {

/// ObjectBox identifier; `0` means "not persisted yet".
 int get id;/// Identifier of the product that was sold at the time of the sale.
///
/// May point at a product that no longer exists.
 int get productId;/// Batch the units were drawn from, so undoing returns them there.
///
/// Null for sales recorded before batches existed.
 int? get batchId;/// Product name captured at the time of the sale.
 String get productName;/// Product barcode captured at the time of the sale.
 String get barcode;/// Product photo file name captured at the time of the sale.
 String? get imageFileName;/// Unit buy price at the time of the sale, used to compute [profit].
 double get buyPrice;/// Unit sell price at the time of the sale.
 double get sellPrice;/// Number of units sold in this transaction.
 int get quantity;/// Moment the sale happened.
 DateTime get soldAt;
/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleCopyWith<Sale> get copyWith => _$SaleCopyWithImpl<Sale>(this as Sale, _$identity);

  /// Serializes this Sale to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sale&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.imageFileName, imageFileName) || other.imageFileName == imageFileName)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.sellPrice, sellPrice) || other.sellPrice == sellPrice)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.soldAt, soldAt) || other.soldAt == soldAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,batchId,productName,barcode,imageFileName,buyPrice,sellPrice,quantity,soldAt);

@override
String toString() {
  return 'Sale(id: $id, productId: $productId, batchId: $batchId, productName: $productName, barcode: $barcode, imageFileName: $imageFileName, buyPrice: $buyPrice, sellPrice: $sellPrice, quantity: $quantity, soldAt: $soldAt)';
}


}

/// @nodoc
abstract mixin class $SaleCopyWith<$Res>  {
  factory $SaleCopyWith(Sale value, $Res Function(Sale) _then) = _$SaleCopyWithImpl;
@useResult
$Res call({
 int id, int productId, int? batchId, String productName, String barcode, String? imageFileName, double buyPrice, double sellPrice, int quantity, DateTime soldAt
});




}
/// @nodoc
class _$SaleCopyWithImpl<$Res>
    implements $SaleCopyWith<$Res> {
  _$SaleCopyWithImpl(this._self, this._then);

  final Sale _self;
  final $Res Function(Sale) _then;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productId = null,Object? batchId = freezed,Object? productName = null,Object? barcode = null,Object? imageFileName = freezed,Object? buyPrice = null,Object? sellPrice = null,Object? quantity = null,Object? soldAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as int?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,imageFileName: freezed == imageFileName ? _self.imageFileName : imageFileName // ignore: cast_nullable_to_non_nullable
as String?,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as double,sellPrice: null == sellPrice ? _self.sellPrice : sellPrice // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,soldAt: null == soldAt ? _self.soldAt : soldAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Sale].
extension SalePatterns on Sale {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Sale value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Sale value)  $default,){
final _that = this;
switch (_that) {
case _Sale():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Sale value)?  $default,){
final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int productId,  int? batchId,  String productName,  String barcode,  String? imageFileName,  double buyPrice,  double sellPrice,  int quantity,  DateTime soldAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that.id,_that.productId,_that.batchId,_that.productName,_that.barcode,_that.imageFileName,_that.buyPrice,_that.sellPrice,_that.quantity,_that.soldAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int productId,  int? batchId,  String productName,  String barcode,  String? imageFileName,  double buyPrice,  double sellPrice,  int quantity,  DateTime soldAt)  $default,) {final _that = this;
switch (_that) {
case _Sale():
return $default(_that.id,_that.productId,_that.batchId,_that.productName,_that.barcode,_that.imageFileName,_that.buyPrice,_that.sellPrice,_that.quantity,_that.soldAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int productId,  int? batchId,  String productName,  String barcode,  String? imageFileName,  double buyPrice,  double sellPrice,  int quantity,  DateTime soldAt)?  $default,) {final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that.id,_that.productId,_that.batchId,_that.productName,_that.barcode,_that.imageFileName,_that.buyPrice,_that.sellPrice,_that.quantity,_that.soldAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Sale extends Sale {
  const _Sale({this.id = 0, required this.productId, this.batchId, required this.productName, this.barcode = '', this.imageFileName, required this.buyPrice, required this.sellPrice, required this.quantity, required this.soldAt}): super._();
  factory _Sale.fromJson(Map<String, dynamic> json) => _$SaleFromJson(json);

/// ObjectBox identifier; `0` means "not persisted yet".
@override@JsonKey() final  int id;
/// Identifier of the product that was sold at the time of the sale.
///
/// May point at a product that no longer exists.
@override final  int productId;
/// Batch the units were drawn from, so undoing returns them there.
///
/// Null for sales recorded before batches existed.
@override final  int? batchId;
/// Product name captured at the time of the sale.
@override final  String productName;
/// Product barcode captured at the time of the sale.
@override@JsonKey() final  String barcode;
/// Product photo file name captured at the time of the sale.
@override final  String? imageFileName;
/// Unit buy price at the time of the sale, used to compute [profit].
@override final  double buyPrice;
/// Unit sell price at the time of the sale.
@override final  double sellPrice;
/// Number of units sold in this transaction.
@override final  int quantity;
/// Moment the sale happened.
@override final  DateTime soldAt;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleCopyWith<_Sale> get copyWith => __$SaleCopyWithImpl<_Sale>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sale&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.imageFileName, imageFileName) || other.imageFileName == imageFileName)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice)&&(identical(other.sellPrice, sellPrice) || other.sellPrice == sellPrice)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.soldAt, soldAt) || other.soldAt == soldAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,batchId,productName,barcode,imageFileName,buyPrice,sellPrice,quantity,soldAt);

@override
String toString() {
  return 'Sale(id: $id, productId: $productId, batchId: $batchId, productName: $productName, barcode: $barcode, imageFileName: $imageFileName, buyPrice: $buyPrice, sellPrice: $sellPrice, quantity: $quantity, soldAt: $soldAt)';
}


}

/// @nodoc
abstract mixin class _$SaleCopyWith<$Res> implements $SaleCopyWith<$Res> {
  factory _$SaleCopyWith(_Sale value, $Res Function(_Sale) _then) = __$SaleCopyWithImpl;
@override @useResult
$Res call({
 int id, int productId, int? batchId, String productName, String barcode, String? imageFileName, double buyPrice, double sellPrice, int quantity, DateTime soldAt
});




}
/// @nodoc
class __$SaleCopyWithImpl<$Res>
    implements _$SaleCopyWith<$Res> {
  __$SaleCopyWithImpl(this._self, this._then);

  final _Sale _self;
  final $Res Function(_Sale) _then;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productId = null,Object? batchId = freezed,Object? productName = null,Object? barcode = null,Object? imageFileName = freezed,Object? buyPrice = null,Object? sellPrice = null,Object? quantity = null,Object? soldAt = null,}) {
  return _then(_Sale(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as int?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,imageFileName: freezed == imageFileName ? _self.imageFileName : imageFileName // ignore: cast_nullable_to_non_nullable
as String?,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as double,sellPrice: null == sellPrice ? _self.sellPrice : sellPrice // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,soldAt: null == soldAt ? _self.soldAt : soldAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
