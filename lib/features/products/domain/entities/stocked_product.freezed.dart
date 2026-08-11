// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stocked_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockedProduct {

/// Identity and pricing.
 Product get product;/// The batches, ordered oldest [Batch.inputDate] first — the order they
/// sell in. May be empty only while a product is being created.
 List<Batch> get batches;
/// Create a copy of StockedProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockedProductCopyWith<StockedProduct> get copyWith => _$StockedProductCopyWithImpl<StockedProduct>(this as StockedProduct, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockedProduct&&(identical(other.product, product) || other.product == product)&&const DeepCollectionEquality().equals(other.batches, batches));
}


@override
int get hashCode => Object.hash(runtimeType,product,const DeepCollectionEquality().hash(batches));

@override
String toString() {
  return 'StockedProduct(product: $product, batches: $batches)';
}


}

/// @nodoc
abstract mixin class $StockedProductCopyWith<$Res>  {
  factory $StockedProductCopyWith(StockedProduct value, $Res Function(StockedProduct) _then) = _$StockedProductCopyWithImpl;
@useResult
$Res call({
 Product product, List<Batch> batches
});


$ProductCopyWith<$Res> get product;

}
/// @nodoc
class _$StockedProductCopyWithImpl<$Res>
    implements $StockedProductCopyWith<$Res> {
  _$StockedProductCopyWithImpl(this._self, this._then);

  final StockedProduct _self;
  final $Res Function(StockedProduct) _then;

/// Create a copy of StockedProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? batches = null,}) {
  return _then(_self.copyWith(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,batches: null == batches ? _self.batches : batches // ignore: cast_nullable_to_non_nullable
as List<Batch>,
  ));
}
/// Create a copy of StockedProduct
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [StockedProduct].
extension StockedProductPatterns on StockedProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockedProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockedProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockedProduct value)  $default,){
final _that = this;
switch (_that) {
case _StockedProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockedProduct value)?  $default,){
final _that = this;
switch (_that) {
case _StockedProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Product product,  List<Batch> batches)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockedProduct() when $default != null:
return $default(_that.product,_that.batches);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Product product,  List<Batch> batches)  $default,) {final _that = this;
switch (_that) {
case _StockedProduct():
return $default(_that.product,_that.batches);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Product product,  List<Batch> batches)?  $default,) {final _that = this;
switch (_that) {
case _StockedProduct() when $default != null:
return $default(_that.product,_that.batches);case _:
  return null;

}
}

}

/// @nodoc


class _StockedProduct extends StockedProduct {
  const _StockedProduct({required this.product, required final  List<Batch> batches}): _batches = batches,super._();
  

/// Identity and pricing.
@override final  Product product;
/// The batches, ordered oldest [Batch.inputDate] first — the order they
/// sell in. May be empty only while a product is being created.
 final  List<Batch> _batches;
/// The batches, ordered oldest [Batch.inputDate] first — the order they
/// sell in. May be empty only while a product is being created.
@override List<Batch> get batches {
  if (_batches is EqualUnmodifiableListView) return _batches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_batches);
}


/// Create a copy of StockedProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockedProductCopyWith<_StockedProduct> get copyWith => __$StockedProductCopyWithImpl<_StockedProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockedProduct&&(identical(other.product, product) || other.product == product)&&const DeepCollectionEquality().equals(other._batches, _batches));
}


@override
int get hashCode => Object.hash(runtimeType,product,const DeepCollectionEquality().hash(_batches));

@override
String toString() {
  return 'StockedProduct(product: $product, batches: $batches)';
}


}

/// @nodoc
abstract mixin class _$StockedProductCopyWith<$Res> implements $StockedProductCopyWith<$Res> {
  factory _$StockedProductCopyWith(_StockedProduct value, $Res Function(_StockedProduct) _then) = __$StockedProductCopyWithImpl;
@override @useResult
$Res call({
 Product product, List<Batch> batches
});


@override $ProductCopyWith<$Res> get product;

}
/// @nodoc
class __$StockedProductCopyWithImpl<$Res>
    implements _$StockedProductCopyWith<$Res> {
  __$StockedProductCopyWithImpl(this._self, this._then);

  final _StockedProduct _self;
  final $Res Function(_StockedProduct) _then;

/// Create a copy of StockedProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? batches = null,}) {
  return _then(_StockedProduct(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,batches: null == batches ? _self._batches : batches // ignore: cast_nullable_to_non_nullable
as List<Batch>,
  ));
}

/// Create a copy of StockedProduct
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

// dart format on
