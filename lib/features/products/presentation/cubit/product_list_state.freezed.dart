// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductListState {

/// Whether the inventory is still loading, ready, or failed to load.
 ProductListStatus get status;/// The complete inventory, most recently changed first.
 List<StockedProduct> get stock;/// The current search text.
 String get query;/// Set when [query] was produced by a scan rather than typed.
///
/// Drives the "Add this product" action on the no-matches state: offering
/// to create a product is only sensible for a real scanned barcode, never
/// for arbitrary typed text.
 String? get scannedBarcode;/// Dashboard figures for the complete inventory.
 InventorySummary get summary;/// Set when the inventory could not be read; the list is replaced by an
/// error view.
 AppFailure? get failure;/// Set when an action (sell, delete) failed; shown once, then cleared.
 AppFailure? get actionFailure;/// Set right after a successful sale; shown once, then cleared.
 Sale? get lastSale;/// Set right after a successful deletion; shown once, then cleared.
 StockedProduct? get lastDeleted;/// Set right after a sale was undone; shown once, then cleared.
 Sale? get lastUndoneSale;
/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListStateCopyWith<ProductListState> get copyWith => _$ProductListStateCopyWithImpl<ProductListState>(this as ProductListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.stock, stock)&&(identical(other.query, query) || other.query == query)&&(identical(other.scannedBarcode, scannedBarcode) || other.scannedBarcode == scannedBarcode)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.lastSale, lastSale) || other.lastSale == lastSale)&&(identical(other.lastDeleted, lastDeleted) || other.lastDeleted == lastDeleted)&&(identical(other.lastUndoneSale, lastUndoneSale) || other.lastUndoneSale == lastUndoneSale));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(stock),query,scannedBarcode,summary,failure,actionFailure,lastSale,lastDeleted,lastUndoneSale);

@override
String toString() {
  return 'ProductListState(status: $status, stock: $stock, query: $query, scannedBarcode: $scannedBarcode, summary: $summary, failure: $failure, actionFailure: $actionFailure, lastSale: $lastSale, lastDeleted: $lastDeleted, lastUndoneSale: $lastUndoneSale)';
}


}

/// @nodoc
abstract mixin class $ProductListStateCopyWith<$Res>  {
  factory $ProductListStateCopyWith(ProductListState value, $Res Function(ProductListState) _then) = _$ProductListStateCopyWithImpl;
@useResult
$Res call({
 ProductListStatus status, List<StockedProduct> stock, String query, String? scannedBarcode, InventorySummary summary, AppFailure? failure, AppFailure? actionFailure, Sale? lastSale, StockedProduct? lastDeleted, Sale? lastUndoneSale
});


$InventorySummaryCopyWith<$Res> get summary;$AppFailureCopyWith<$Res>? get failure;$AppFailureCopyWith<$Res>? get actionFailure;$SaleCopyWith<$Res>? get lastSale;$StockedProductCopyWith<$Res>? get lastDeleted;$SaleCopyWith<$Res>? get lastUndoneSale;

}
/// @nodoc
class _$ProductListStateCopyWithImpl<$Res>
    implements $ProductListStateCopyWith<$Res> {
  _$ProductListStateCopyWithImpl(this._self, this._then);

  final ProductListState _self;
  final $Res Function(ProductListState) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? stock = null,Object? query = null,Object? scannedBarcode = freezed,Object? summary = null,Object? failure = freezed,Object? actionFailure = freezed,Object? lastSale = freezed,Object? lastDeleted = freezed,Object? lastUndoneSale = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductListStatus,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as List<StockedProduct>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,scannedBarcode: freezed == scannedBarcode ? _self.scannedBarcode : scannedBarcode // ignore: cast_nullable_to_non_nullable
as String?,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as InventorySummary,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,lastSale: freezed == lastSale ? _self.lastSale : lastSale // ignore: cast_nullable_to_non_nullable
as Sale?,lastDeleted: freezed == lastDeleted ? _self.lastDeleted : lastDeleted // ignore: cast_nullable_to_non_nullable
as StockedProduct?,lastUndoneSale: freezed == lastUndoneSale ? _self.lastUndoneSale : lastUndoneSale // ignore: cast_nullable_to_non_nullable
as Sale?,
  ));
}
/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySummaryCopyWith<$Res> get summary {
  
  return $InventorySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProductListState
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
}/// Create a copy of ProductListState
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
}/// Create a copy of ProductListState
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
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockedProductCopyWith<$Res>? get lastDeleted {
    if (_self.lastDeleted == null) {
    return null;
  }

  return $StockedProductCopyWith<$Res>(_self.lastDeleted!, (value) {
    return _then(_self.copyWith(lastDeleted: value));
  });
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleCopyWith<$Res>? get lastUndoneSale {
    if (_self.lastUndoneSale == null) {
    return null;
  }

  return $SaleCopyWith<$Res>(_self.lastUndoneSale!, (value) {
    return _then(_self.copyWith(lastUndoneSale: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductListState].
extension ProductListStatePatterns on ProductListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductListState value)  $default,){
final _that = this;
switch (_that) {
case _ProductListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductListState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductListStatus status,  List<StockedProduct> stock,  String query,  String? scannedBarcode,  InventorySummary summary,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastSale,  StockedProduct? lastDeleted,  Sale? lastUndoneSale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
return $default(_that.status,_that.stock,_that.query,_that.scannedBarcode,_that.summary,_that.failure,_that.actionFailure,_that.lastSale,_that.lastDeleted,_that.lastUndoneSale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductListStatus status,  List<StockedProduct> stock,  String query,  String? scannedBarcode,  InventorySummary summary,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastSale,  StockedProduct? lastDeleted,  Sale? lastUndoneSale)  $default,) {final _that = this;
switch (_that) {
case _ProductListState():
return $default(_that.status,_that.stock,_that.query,_that.scannedBarcode,_that.summary,_that.failure,_that.actionFailure,_that.lastSale,_that.lastDeleted,_that.lastUndoneSale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductListStatus status,  List<StockedProduct> stock,  String query,  String? scannedBarcode,  InventorySummary summary,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastSale,  StockedProduct? lastDeleted,  Sale? lastUndoneSale)?  $default,) {final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
return $default(_that.status,_that.stock,_that.query,_that.scannedBarcode,_that.summary,_that.failure,_that.actionFailure,_that.lastSale,_that.lastDeleted,_that.lastUndoneSale);case _:
  return null;

}
}

}

/// @nodoc


class _ProductListState extends ProductListState {
  const _ProductListState({this.status = ProductListStatus.loading, final  List<StockedProduct> stock = const <StockedProduct>[], this.query = '', this.scannedBarcode, this.summary = InventorySummary.empty, this.failure, this.actionFailure, this.lastSale, this.lastDeleted, this.lastUndoneSale}): _stock = stock,super._();
  

/// Whether the inventory is still loading, ready, or failed to load.
@override@JsonKey() final  ProductListStatus status;
/// The complete inventory, most recently changed first.
 final  List<StockedProduct> _stock;
/// The complete inventory, most recently changed first.
@override@JsonKey() List<StockedProduct> get stock {
  if (_stock is EqualUnmodifiableListView) return _stock;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stock);
}

/// The current search text.
@override@JsonKey() final  String query;
/// Set when [query] was produced by a scan rather than typed.
///
/// Drives the "Add this product" action on the no-matches state: offering
/// to create a product is only sensible for a real scanned barcode, never
/// for arbitrary typed text.
@override final  String? scannedBarcode;
/// Dashboard figures for the complete inventory.
@override@JsonKey() final  InventorySummary summary;
/// Set when the inventory could not be read; the list is replaced by an
/// error view.
@override final  AppFailure? failure;
/// Set when an action (sell, delete) failed; shown once, then cleared.
@override final  AppFailure? actionFailure;
/// Set right after a successful sale; shown once, then cleared.
@override final  Sale? lastSale;
/// Set right after a successful deletion; shown once, then cleared.
@override final  StockedProduct? lastDeleted;
/// Set right after a sale was undone; shown once, then cleared.
@override final  Sale? lastUndoneSale;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductListStateCopyWith<_ProductListState> get copyWith => __$ProductListStateCopyWithImpl<_ProductListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._stock, _stock)&&(identical(other.query, query) || other.query == query)&&(identical(other.scannedBarcode, scannedBarcode) || other.scannedBarcode == scannedBarcode)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.lastSale, lastSale) || other.lastSale == lastSale)&&(identical(other.lastDeleted, lastDeleted) || other.lastDeleted == lastDeleted)&&(identical(other.lastUndoneSale, lastUndoneSale) || other.lastUndoneSale == lastUndoneSale));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_stock),query,scannedBarcode,summary,failure,actionFailure,lastSale,lastDeleted,lastUndoneSale);

@override
String toString() {
  return 'ProductListState(status: $status, stock: $stock, query: $query, scannedBarcode: $scannedBarcode, summary: $summary, failure: $failure, actionFailure: $actionFailure, lastSale: $lastSale, lastDeleted: $lastDeleted, lastUndoneSale: $lastUndoneSale)';
}


}

/// @nodoc
abstract mixin class _$ProductListStateCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory _$ProductListStateCopyWith(_ProductListState value, $Res Function(_ProductListState) _then) = __$ProductListStateCopyWithImpl;
@override @useResult
$Res call({
 ProductListStatus status, List<StockedProduct> stock, String query, String? scannedBarcode, InventorySummary summary, AppFailure? failure, AppFailure? actionFailure, Sale? lastSale, StockedProduct? lastDeleted, Sale? lastUndoneSale
});


@override $InventorySummaryCopyWith<$Res> get summary;@override $AppFailureCopyWith<$Res>? get failure;@override $AppFailureCopyWith<$Res>? get actionFailure;@override $SaleCopyWith<$Res>? get lastSale;@override $StockedProductCopyWith<$Res>? get lastDeleted;@override $SaleCopyWith<$Res>? get lastUndoneSale;

}
/// @nodoc
class __$ProductListStateCopyWithImpl<$Res>
    implements _$ProductListStateCopyWith<$Res> {
  __$ProductListStateCopyWithImpl(this._self, this._then);

  final _ProductListState _self;
  final $Res Function(_ProductListState) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? stock = null,Object? query = null,Object? scannedBarcode = freezed,Object? summary = null,Object? failure = freezed,Object? actionFailure = freezed,Object? lastSale = freezed,Object? lastDeleted = freezed,Object? lastUndoneSale = freezed,}) {
  return _then(_ProductListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductListStatus,stock: null == stock ? _self._stock : stock // ignore: cast_nullable_to_non_nullable
as List<StockedProduct>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,scannedBarcode: freezed == scannedBarcode ? _self.scannedBarcode : scannedBarcode // ignore: cast_nullable_to_non_nullable
as String?,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as InventorySummary,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,lastSale: freezed == lastSale ? _self.lastSale : lastSale // ignore: cast_nullable_to_non_nullable
as Sale?,lastDeleted: freezed == lastDeleted ? _self.lastDeleted : lastDeleted // ignore: cast_nullable_to_non_nullable
as StockedProduct?,lastUndoneSale: freezed == lastUndoneSale ? _self.lastUndoneSale : lastUndoneSale // ignore: cast_nullable_to_non_nullable
as Sale?,
  ));
}

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySummaryCopyWith<$Res> get summary {
  
  return $InventorySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProductListState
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
}/// Create a copy of ProductListState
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
}/// Create a copy of ProductListState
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
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockedProductCopyWith<$Res>? get lastDeleted {
    if (_self.lastDeleted == null) {
    return null;
  }

  return $StockedProductCopyWith<$Res>(_self.lastDeleted!, (value) {
    return _then(_self.copyWith(lastDeleted: value));
  });
}/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleCopyWith<$Res>? get lastUndoneSale {
    if (_self.lastUndoneSale == null) {
    return null;
  }

  return $SaleCopyWith<$Res>(_self.lastUndoneSale!, (value) {
    return _then(_self.copyWith(lastUndoneSale: value));
  });
}
}

// dart format on
