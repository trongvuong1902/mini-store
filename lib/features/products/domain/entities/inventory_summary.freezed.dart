// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventorySummary {

/// Number of distinct products in the inventory.
 int get totalProducts;/// Number of units across every batch of every product.
 int get totalUnits;/// Sum of `buyPrice × quantity` over every batch.
 double get inventoryValue;/// Sum of `sellPrice × quantity` over every **priced** product.
 double get potentialRevenue;/// Profit the priced stock would return, ignoring the unpriced entirely.
///
/// Deliberately *not* [potentialRevenue] minus [inventoryValue]: unpriced
/// stock contributes cost to that total but can contribute no revenue, so
/// the subtraction would report a loss for stock nobody has priced yet.
 double get potentialProfit;/// How many products are still waiting for a price.
///
/// [potentialRevenue] and [potentialProfit] describe only the priced
/// subset. A figure computed over a subset without saying so is a figure
/// that misleads, so the dashboard says so.
 int get unpricedCount;
/// Create a copy of InventorySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySummaryCopyWith<InventorySummary> get copyWith => _$InventorySummaryCopyWithImpl<InventorySummary>(this as InventorySummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySummary&&(identical(other.totalProducts, totalProducts) || other.totalProducts == totalProducts)&&(identical(other.totalUnits, totalUnits) || other.totalUnits == totalUnits)&&(identical(other.inventoryValue, inventoryValue) || other.inventoryValue == inventoryValue)&&(identical(other.potentialRevenue, potentialRevenue) || other.potentialRevenue == potentialRevenue)&&(identical(other.potentialProfit, potentialProfit) || other.potentialProfit == potentialProfit)&&(identical(other.unpricedCount, unpricedCount) || other.unpricedCount == unpricedCount));
}


@override
int get hashCode => Object.hash(runtimeType,totalProducts,totalUnits,inventoryValue,potentialRevenue,potentialProfit,unpricedCount);

@override
String toString() {
  return 'InventorySummary(totalProducts: $totalProducts, totalUnits: $totalUnits, inventoryValue: $inventoryValue, potentialRevenue: $potentialRevenue, potentialProfit: $potentialProfit, unpricedCount: $unpricedCount)';
}


}

/// @nodoc
abstract mixin class $InventorySummaryCopyWith<$Res>  {
  factory $InventorySummaryCopyWith(InventorySummary value, $Res Function(InventorySummary) _then) = _$InventorySummaryCopyWithImpl;
@useResult
$Res call({
 int totalProducts, int totalUnits, double inventoryValue, double potentialRevenue, double potentialProfit, int unpricedCount
});




}
/// @nodoc
class _$InventorySummaryCopyWithImpl<$Res>
    implements $InventorySummaryCopyWith<$Res> {
  _$InventorySummaryCopyWithImpl(this._self, this._then);

  final InventorySummary _self;
  final $Res Function(InventorySummary) _then;

/// Create a copy of InventorySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalProducts = null,Object? totalUnits = null,Object? inventoryValue = null,Object? potentialRevenue = null,Object? potentialProfit = null,Object? unpricedCount = null,}) {
  return _then(_self.copyWith(
totalProducts: null == totalProducts ? _self.totalProducts : totalProducts // ignore: cast_nullable_to_non_nullable
as int,totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,inventoryValue: null == inventoryValue ? _self.inventoryValue : inventoryValue // ignore: cast_nullable_to_non_nullable
as double,potentialRevenue: null == potentialRevenue ? _self.potentialRevenue : potentialRevenue // ignore: cast_nullable_to_non_nullable
as double,potentialProfit: null == potentialProfit ? _self.potentialProfit : potentialProfit // ignore: cast_nullable_to_non_nullable
as double,unpricedCount: null == unpricedCount ? _self.unpricedCount : unpricedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InventorySummary].
extension InventorySummaryPatterns on InventorySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySummary value)  $default,){
final _that = this;
switch (_that) {
case _InventorySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySummary value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalProducts,  int totalUnits,  double inventoryValue,  double potentialRevenue,  double potentialProfit,  int unpricedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySummary() when $default != null:
return $default(_that.totalProducts,_that.totalUnits,_that.inventoryValue,_that.potentialRevenue,_that.potentialProfit,_that.unpricedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalProducts,  int totalUnits,  double inventoryValue,  double potentialRevenue,  double potentialProfit,  int unpricedCount)  $default,) {final _that = this;
switch (_that) {
case _InventorySummary():
return $default(_that.totalProducts,_that.totalUnits,_that.inventoryValue,_that.potentialRevenue,_that.potentialProfit,_that.unpricedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalProducts,  int totalUnits,  double inventoryValue,  double potentialRevenue,  double potentialProfit,  int unpricedCount)?  $default,) {final _that = this;
switch (_that) {
case _InventorySummary() when $default != null:
return $default(_that.totalProducts,_that.totalUnits,_that.inventoryValue,_that.potentialRevenue,_that.potentialProfit,_that.unpricedCount);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySummary extends InventorySummary {
  const _InventorySummary({required this.totalProducts, required this.totalUnits, required this.inventoryValue, required this.potentialRevenue, required this.potentialProfit, required this.unpricedCount}): super._();
  

/// Number of distinct products in the inventory.
@override final  int totalProducts;
/// Number of units across every batch of every product.
@override final  int totalUnits;
/// Sum of `buyPrice × quantity` over every batch.
@override final  double inventoryValue;
/// Sum of `sellPrice × quantity` over every **priced** product.
@override final  double potentialRevenue;
/// Profit the priced stock would return, ignoring the unpriced entirely.
///
/// Deliberately *not* [potentialRevenue] minus [inventoryValue]: unpriced
/// stock contributes cost to that total but can contribute no revenue, so
/// the subtraction would report a loss for stock nobody has priced yet.
@override final  double potentialProfit;
/// How many products are still waiting for a price.
///
/// [potentialRevenue] and [potentialProfit] describe only the priced
/// subset. A figure computed over a subset without saying so is a figure
/// that misleads, so the dashboard says so.
@override final  int unpricedCount;

/// Create a copy of InventorySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySummaryCopyWith<_InventorySummary> get copyWith => __$InventorySummaryCopyWithImpl<_InventorySummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySummary&&(identical(other.totalProducts, totalProducts) || other.totalProducts == totalProducts)&&(identical(other.totalUnits, totalUnits) || other.totalUnits == totalUnits)&&(identical(other.inventoryValue, inventoryValue) || other.inventoryValue == inventoryValue)&&(identical(other.potentialRevenue, potentialRevenue) || other.potentialRevenue == potentialRevenue)&&(identical(other.potentialProfit, potentialProfit) || other.potentialProfit == potentialProfit)&&(identical(other.unpricedCount, unpricedCount) || other.unpricedCount == unpricedCount));
}


@override
int get hashCode => Object.hash(runtimeType,totalProducts,totalUnits,inventoryValue,potentialRevenue,potentialProfit,unpricedCount);

@override
String toString() {
  return 'InventorySummary(totalProducts: $totalProducts, totalUnits: $totalUnits, inventoryValue: $inventoryValue, potentialRevenue: $potentialRevenue, potentialProfit: $potentialProfit, unpricedCount: $unpricedCount)';
}


}

/// @nodoc
abstract mixin class _$InventorySummaryCopyWith<$Res> implements $InventorySummaryCopyWith<$Res> {
  factory _$InventorySummaryCopyWith(_InventorySummary value, $Res Function(_InventorySummary) _then) = __$InventorySummaryCopyWithImpl;
@override @useResult
$Res call({
 int totalProducts, int totalUnits, double inventoryValue, double potentialRevenue, double potentialProfit, int unpricedCount
});




}
/// @nodoc
class __$InventorySummaryCopyWithImpl<$Res>
    implements _$InventorySummaryCopyWith<$Res> {
  __$InventorySummaryCopyWithImpl(this._self, this._then);

  final _InventorySummary _self;
  final $Res Function(_InventorySummary) _then;

/// Create a copy of InventorySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalProducts = null,Object? totalUnits = null,Object? inventoryValue = null,Object? potentialRevenue = null,Object? potentialProfit = null,Object? unpricedCount = null,}) {
  return _then(_InventorySummary(
totalProducts: null == totalProducts ? _self.totalProducts : totalProducts // ignore: cast_nullable_to_non_nullable
as int,totalUnits: null == totalUnits ? _self.totalUnits : totalUnits // ignore: cast_nullable_to_non_nullable
as int,inventoryValue: null == inventoryValue ? _self.inventoryValue : inventoryValue // ignore: cast_nullable_to_non_nullable
as double,potentialRevenue: null == potentialRevenue ? _self.potentialRevenue : potentialRevenue // ignore: cast_nullable_to_non_nullable
as double,potentialProfit: null == potentialProfit ? _self.potentialProfit : potentialProfit // ignore: cast_nullable_to_non_nullable
as double,unpricedCount: null == unpricedCount ? _self.unpricedCount : unpricedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
