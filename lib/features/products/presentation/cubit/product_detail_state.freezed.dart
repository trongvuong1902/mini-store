// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductDetailState {

/// Whether the product is loading, ready, gone, or failed to load.
 ProductDetailStatus get status;/// The product with every batch of it, oldest input date first.
 StockedProduct? get item;/// Set when the product could not be read; the body is replaced by an
/// error view.
 AppFailure? get failure;/// Set when an action (save, delete, sell) failed; shown once.
 AppFailure? get actionFailure;/// Set right after a successful sale; shown once, then cleared.
 Sale? get lastSale;
/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailStateCopyWith<ProductDetailState> get copyWith => _$ProductDetailStateCopyWithImpl<ProductDetailState>(this as ProductDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.item, item) || other.item == item)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.lastSale, lastSale) || other.lastSale == lastSale));
}


@override
int get hashCode => Object.hash(runtimeType,status,item,failure,actionFailure,lastSale);

@override
String toString() {
  return 'ProductDetailState(status: $status, item: $item, failure: $failure, actionFailure: $actionFailure, lastSale: $lastSale)';
}


}

/// @nodoc
abstract mixin class $ProductDetailStateCopyWith<$Res>  {
  factory $ProductDetailStateCopyWith(ProductDetailState value, $Res Function(ProductDetailState) _then) = _$ProductDetailStateCopyWithImpl;
@useResult
$Res call({
 ProductDetailStatus status, StockedProduct? item, AppFailure? failure, AppFailure? actionFailure, Sale? lastSale
});


$StockedProductCopyWith<$Res>? get item;$AppFailureCopyWith<$Res>? get failure;$AppFailureCopyWith<$Res>? get actionFailure;$SaleCopyWith<$Res>? get lastSale;

}
/// @nodoc
class _$ProductDetailStateCopyWithImpl<$Res>
    implements $ProductDetailStateCopyWith<$Res> {
  _$ProductDetailStateCopyWithImpl(this._self, this._then);

  final ProductDetailState _self;
  final $Res Function(ProductDetailState) _then;

/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? item = freezed,Object? failure = freezed,Object? actionFailure = freezed,Object? lastSale = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductDetailStatus,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as StockedProduct?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,lastSale: freezed == lastSale ? _self.lastSale : lastSale // ignore: cast_nullable_to_non_nullable
as Sale?,
  ));
}
/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockedProductCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $StockedProductCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $AppFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppFailureCopyWith<$Res>? get actionFailure {
    if (_self.actionFailure == null) {
    return null;
  }

  return $AppFailureCopyWith<$Res>(_self.actionFailure!, (value) {
    return _then(_self.copyWith(actionFailure: value));
  });
}/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleCopyWith<$Res>? get lastSale {
    if (_self.lastSale == null) {
    return null;
  }

  return $SaleCopyWith<$Res>(_self.lastSale!, (value) {
    return _then(_self.copyWith(lastSale: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetailState].
extension ProductDetailStatePatterns on ProductDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailState value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductDetailStatus status,  StockedProduct? item,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastSale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
return $default(_that.status,_that.item,_that.failure,_that.actionFailure,_that.lastSale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductDetailStatus status,  StockedProduct? item,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastSale)  $default,) {final _that = this;
switch (_that) {
case _ProductDetailState():
return $default(_that.status,_that.item,_that.failure,_that.actionFailure,_that.lastSale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductDetailStatus status,  StockedProduct? item,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastSale)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
return $default(_that.status,_that.item,_that.failure,_that.actionFailure,_that.lastSale);case _:
  return null;

}
}

}

/// @nodoc


class _ProductDetailState extends ProductDetailState {
  const _ProductDetailState({this.status = ProductDetailStatus.loading, this.item, this.failure, this.actionFailure, this.lastSale}): super._();
  

/// Whether the product is loading, ready, gone, or failed to load.
@override@JsonKey() final  ProductDetailStatus status;
/// The product with every batch of it, oldest input date first.
@override final  StockedProduct? item;
/// Set when the product could not be read; the body is replaced by an
/// error view.
@override final  AppFailure? failure;
/// Set when an action (save, delete, sell) failed; shown once.
@override final  AppFailure? actionFailure;
/// Set right after a successful sale; shown once, then cleared.
@override final  Sale? lastSale;

/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailStateCopyWith<_ProductDetailState> get copyWith => __$ProductDetailStateCopyWithImpl<_ProductDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.item, item) || other.item == item)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.lastSale, lastSale) || other.lastSale == lastSale));
}


@override
int get hashCode => Object.hash(runtimeType,status,item,failure,actionFailure,lastSale);

@override
String toString() {
  return 'ProductDetailState(status: $status, item: $item, failure: $failure, actionFailure: $actionFailure, lastSale: $lastSale)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailStateCopyWith<$Res> implements $ProductDetailStateCopyWith<$Res> {
  factory _$ProductDetailStateCopyWith(_ProductDetailState value, $Res Function(_ProductDetailState) _then) = __$ProductDetailStateCopyWithImpl;
@override @useResult
$Res call({
 ProductDetailStatus status, StockedProduct? item, AppFailure? failure, AppFailure? actionFailure, Sale? lastSale
});


@override $StockedProductCopyWith<$Res>? get item;@override $AppFailureCopyWith<$Res>? get failure;@override $AppFailureCopyWith<$Res>? get actionFailure;@override $SaleCopyWith<$Res>? get lastSale;

}
/// @nodoc
class __$ProductDetailStateCopyWithImpl<$Res>
    implements _$ProductDetailStateCopyWith<$Res> {
  __$ProductDetailStateCopyWithImpl(this._self, this._then);

  final _ProductDetailState _self;
  final $Res Function(_ProductDetailState) _then;

/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? item = freezed,Object? failure = freezed,Object? actionFailure = freezed,Object? lastSale = freezed,}) {
  return _then(_ProductDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductDetailStatus,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as StockedProduct?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,lastSale: freezed == lastSale ? _self.lastSale : lastSale // ignore: cast_nullable_to_non_nullable
as Sale?,
  ));
}

/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockedProductCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $StockedProductCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $AppFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppFailureCopyWith<$Res>? get actionFailure {
    if (_self.actionFailure == null) {
    return null;
  }

  return $AppFailureCopyWith<$Res>(_self.actionFailure!, (value) {
    return _then(_self.copyWith(actionFailure: value));
  });
}/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleCopyWith<$Res>? get lastSale {
    if (_self.lastSale == null) {
    return null;
  }

  return $SaleCopyWith<$Res>(_self.lastSale!, (value) {
    return _then(_self.copyWith(lastSale: value));
  });
}
}

// dart format on
