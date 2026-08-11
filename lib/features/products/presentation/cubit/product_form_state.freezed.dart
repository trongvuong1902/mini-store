// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductFormState {

/// Whether the form is loading, ready, or pointed at a deleted product.
 ProductFormStatus get status;/// The product being edited, or `null` when creating a new one.
 Product? get product;/// Barcode currently attached to the form.
 String get barcode;/// File name of the photo currently attached to the form.
 String? get imageFileName;/// Input date of the first batch, when creating.
///
/// Defaults to now and is editable. `null` while loading, and unused when
/// editing an existing product.
 DateTime? get inputDate;/// The product this barcode already belongs to, when creating from a scan.
///
/// Drives the "already in stock" list and the recommended prices.
 StockedProduct? get existing;/// Whether a photo is being picked and copied into local storage.
 bool get isPickingImage;/// Whether the form is being written to the database.
 bool get isSaving;/// Set when an action failed; shown once, then cleared.
 AppFailure? get failure;/// Set once the product has been written; the page pops on this.
 Product? get savedProduct;
/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductFormStateCopyWith<ProductFormState> get copyWith => _$ProductFormStateCopyWithImpl<ProductFormState>(this as ProductFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.product, product) || other.product == product)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.imageFileName, imageFileName) || other.imageFileName == imageFileName)&&(identical(other.inputDate, inputDate) || other.inputDate == inputDate)&&(identical(other.existing, existing) || other.existing == existing)&&(identical(other.isPickingImage, isPickingImage) || other.isPickingImage == isPickingImage)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.savedProduct, savedProduct) || other.savedProduct == savedProduct));
}


@override
int get hashCode => Object.hash(runtimeType,status,product,barcode,imageFileName,inputDate,existing,isPickingImage,isSaving,failure,savedProduct);

@override
String toString() {
  return 'ProductFormState(status: $status, product: $product, barcode: $barcode, imageFileName: $imageFileName, inputDate: $inputDate, existing: $existing, isPickingImage: $isPickingImage, isSaving: $isSaving, failure: $failure, savedProduct: $savedProduct)';
}


}

/// @nodoc
abstract mixin class $ProductFormStateCopyWith<$Res>  {
  factory $ProductFormStateCopyWith(ProductFormState value, $Res Function(ProductFormState) _then) = _$ProductFormStateCopyWithImpl;
@useResult
$Res call({
 ProductFormStatus status, Product? product, String barcode, String? imageFileName, DateTime? inputDate, StockedProduct? existing, bool isPickingImage, bool isSaving, AppFailure? failure, Product? savedProduct
});


$ProductCopyWith<$Res>? get product;$StockedProductCopyWith<$Res>? get existing;$AppFailureCopyWith<$Res>? get failure;$ProductCopyWith<$Res>? get savedProduct;

}
/// @nodoc
class _$ProductFormStateCopyWithImpl<$Res>
    implements $ProductFormStateCopyWith<$Res> {
  _$ProductFormStateCopyWithImpl(this._self, this._then);

  final ProductFormState _self;
  final $Res Function(ProductFormState) _then;

/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? product = freezed,Object? barcode = null,Object? imageFileName = freezed,Object? inputDate = freezed,Object? existing = freezed,Object? isPickingImage = null,Object? isSaving = null,Object? failure = freezed,Object? savedProduct = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductFormStatus,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product?,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,imageFileName: freezed == imageFileName ? _self.imageFileName : imageFileName // ignore: cast_nullable_to_non_nullable
as String?,inputDate: freezed == inputDate ? _self.inputDate : inputDate // ignore: cast_nullable_to_non_nullable
as DateTime?,existing: freezed == existing ? _self.existing : existing // ignore: cast_nullable_to_non_nullable
as StockedProduct?,isPickingImage: null == isPickingImage ? _self.isPickingImage : isPickingImage // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,savedProduct: freezed == savedProduct ? _self.savedProduct : savedProduct // ignore: cast_nullable_to_non_nullable
as Product?,
  ));
}
/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res>? get product {
    if (_self.product == null) {
    return null;
  }

  return $ProductCopyWith<$Res>(_self.product!, (value) {
    return _then(_self.copyWith(product: value));
  });
}/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockedProductCopyWith<$Res>? get existing {
    if (_self.existing == null) {
    return null;
  }

  return $StockedProductCopyWith<$Res>(_self.existing!, (value) {
    return _then(_self.copyWith(existing: value));
  });
}/// Create a copy of ProductFormState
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
}/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res>? get savedProduct {
    if (_self.savedProduct == null) {
    return null;
  }

  return $ProductCopyWith<$Res>(_self.savedProduct!, (value) {
    return _then(_self.copyWith(savedProduct: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductFormState].
extension ProductFormStatePatterns on ProductFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductFormState value)  $default,){
final _that = this;
switch (_that) {
case _ProductFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductFormState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductFormStatus status,  Product? product,  String barcode,  String? imageFileName,  DateTime? inputDate,  StockedProduct? existing,  bool isPickingImage,  bool isSaving,  AppFailure? failure,  Product? savedProduct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductFormState() when $default != null:
return $default(_that.status,_that.product,_that.barcode,_that.imageFileName,_that.inputDate,_that.existing,_that.isPickingImage,_that.isSaving,_that.failure,_that.savedProduct);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductFormStatus status,  Product? product,  String barcode,  String? imageFileName,  DateTime? inputDate,  StockedProduct? existing,  bool isPickingImage,  bool isSaving,  AppFailure? failure,  Product? savedProduct)  $default,) {final _that = this;
switch (_that) {
case _ProductFormState():
return $default(_that.status,_that.product,_that.barcode,_that.imageFileName,_that.inputDate,_that.existing,_that.isPickingImage,_that.isSaving,_that.failure,_that.savedProduct);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductFormStatus status,  Product? product,  String barcode,  String? imageFileName,  DateTime? inputDate,  StockedProduct? existing,  bool isPickingImage,  bool isSaving,  AppFailure? failure,  Product? savedProduct)?  $default,) {final _that = this;
switch (_that) {
case _ProductFormState() when $default != null:
return $default(_that.status,_that.product,_that.barcode,_that.imageFileName,_that.inputDate,_that.existing,_that.isPickingImage,_that.isSaving,_that.failure,_that.savedProduct);case _:
  return null;

}
}

}

/// @nodoc


class _ProductFormState extends ProductFormState {
  const _ProductFormState({this.status = ProductFormStatus.loading, this.product, this.barcode = '', this.imageFileName, this.inputDate, this.existing, this.isPickingImage = false, this.isSaving = false, this.failure, this.savedProduct}): super._();
  

/// Whether the form is loading, ready, or pointed at a deleted product.
@override@JsonKey() final  ProductFormStatus status;
/// The product being edited, or `null` when creating a new one.
@override final  Product? product;
/// Barcode currently attached to the form.
@override@JsonKey() final  String barcode;
/// File name of the photo currently attached to the form.
@override final  String? imageFileName;
/// Input date of the first batch, when creating.
///
/// Defaults to now and is editable. `null` while loading, and unused when
/// editing an existing product.
@override final  DateTime? inputDate;
/// The product this barcode already belongs to, when creating from a scan.
///
/// Drives the "already in stock" list and the recommended prices.
@override final  StockedProduct? existing;
/// Whether a photo is being picked and copied into local storage.
@override@JsonKey() final  bool isPickingImage;
/// Whether the form is being written to the database.
@override@JsonKey() final  bool isSaving;
/// Set when an action failed; shown once, then cleared.
@override final  AppFailure? failure;
/// Set once the product has been written; the page pops on this.
@override final  Product? savedProduct;

/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductFormStateCopyWith<_ProductFormState> get copyWith => __$ProductFormStateCopyWithImpl<_ProductFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.product, product) || other.product == product)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.imageFileName, imageFileName) || other.imageFileName == imageFileName)&&(identical(other.inputDate, inputDate) || other.inputDate == inputDate)&&(identical(other.existing, existing) || other.existing == existing)&&(identical(other.isPickingImage, isPickingImage) || other.isPickingImage == isPickingImage)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.savedProduct, savedProduct) || other.savedProduct == savedProduct));
}


@override
int get hashCode => Object.hash(runtimeType,status,product,barcode,imageFileName,inputDate,existing,isPickingImage,isSaving,failure,savedProduct);

@override
String toString() {
  return 'ProductFormState(status: $status, product: $product, barcode: $barcode, imageFileName: $imageFileName, inputDate: $inputDate, existing: $existing, isPickingImage: $isPickingImage, isSaving: $isSaving, failure: $failure, savedProduct: $savedProduct)';
}


}

/// @nodoc
abstract mixin class _$ProductFormStateCopyWith<$Res> implements $ProductFormStateCopyWith<$Res> {
  factory _$ProductFormStateCopyWith(_ProductFormState value, $Res Function(_ProductFormState) _then) = __$ProductFormStateCopyWithImpl;
@override @useResult
$Res call({
 ProductFormStatus status, Product? product, String barcode, String? imageFileName, DateTime? inputDate, StockedProduct? existing, bool isPickingImage, bool isSaving, AppFailure? failure, Product? savedProduct
});


@override $ProductCopyWith<$Res>? get product;@override $StockedProductCopyWith<$Res>? get existing;@override $AppFailureCopyWith<$Res>? get failure;@override $ProductCopyWith<$Res>? get savedProduct;

}
/// @nodoc
class __$ProductFormStateCopyWithImpl<$Res>
    implements _$ProductFormStateCopyWith<$Res> {
  __$ProductFormStateCopyWithImpl(this._self, this._then);

  final _ProductFormState _self;
  final $Res Function(_ProductFormState) _then;

/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? product = freezed,Object? barcode = null,Object? imageFileName = freezed,Object? inputDate = freezed,Object? existing = freezed,Object? isPickingImage = null,Object? isSaving = null,Object? failure = freezed,Object? savedProduct = freezed,}) {
  return _then(_ProductFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductFormStatus,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product?,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String,imageFileName: freezed == imageFileName ? _self.imageFileName : imageFileName // ignore: cast_nullable_to_non_nullable
as String?,inputDate: freezed == inputDate ? _self.inputDate : inputDate // ignore: cast_nullable_to_non_nullable
as DateTime?,existing: freezed == existing ? _self.existing : existing // ignore: cast_nullable_to_non_nullable
as StockedProduct?,isPickingImage: null == isPickingImage ? _self.isPickingImage : isPickingImage // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,savedProduct: freezed == savedProduct ? _self.savedProduct : savedProduct // ignore: cast_nullable_to_non_nullable
as Product?,
  ));
}

/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res>? get product {
    if (_self.product == null) {
    return null;
  }

  return $ProductCopyWith<$Res>(_self.product!, (value) {
    return _then(_self.copyWith(product: value));
  });
}/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockedProductCopyWith<$Res>? get existing {
    if (_self.existing == null) {
    return null;
  }

  return $StockedProductCopyWith<$Res>(_self.existing!, (value) {
    return _then(_self.copyWith(existing: value));
  });
}/// Create a copy of ProductFormState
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
}/// Create a copy of ProductFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res>? get savedProduct {
    if (_self.savedProduct == null) {
    return null;
  }

  return $ProductCopyWith<$Res>(_self.savedProduct!, (value) {
    return _then(_self.copyWith(savedProduct: value));
  });
}
}

// dart format on
