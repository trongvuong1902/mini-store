// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sale_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SaleHistoryState {

/// Whether the history is still loading, ready, or failed to load.
 SaleHistoryStatus get status;/// Every recorded sale, newest first.
 List<Sale> get sales;/// Set when the history could not be read; the list is replaced by an
/// error view.
 AppFailure? get failure;/// Set when an undo failed; shown once, then cleared.
 AppFailure? get actionFailure;/// Set right after a sale was undone; shown once, then cleared.
 Sale? get lastUndone;
/// Create a copy of SaleHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleHistoryStateCopyWith<SaleHistoryState> get copyWith => _$SaleHistoryStateCopyWithImpl<SaleHistoryState>(this as SaleHistoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaleHistoryState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.sales, sales)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.lastUndone, lastUndone) || other.lastUndone == lastUndone));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(sales),failure,actionFailure,lastUndone);

@override
String toString() {
  return 'SaleHistoryState(status: $status, sales: $sales, failure: $failure, actionFailure: $actionFailure, lastUndone: $lastUndone)';
}


}

/// @nodoc
abstract mixin class $SaleHistoryStateCopyWith<$Res>  {
  factory $SaleHistoryStateCopyWith(SaleHistoryState value, $Res Function(SaleHistoryState) _then) = _$SaleHistoryStateCopyWithImpl;
@useResult
$Res call({
 SaleHistoryStatus status, List<Sale> sales, AppFailure? failure, AppFailure? actionFailure, Sale? lastUndone
});


$AppFailureCopyWith<$Res>? get failure;$AppFailureCopyWith<$Res>? get actionFailure;$SaleCopyWith<$Res>? get lastUndone;

}
/// @nodoc
class _$SaleHistoryStateCopyWithImpl<$Res>
    implements $SaleHistoryStateCopyWith<$Res> {
  _$SaleHistoryStateCopyWithImpl(this._self, this._then);

  final SaleHistoryState _self;
  final $Res Function(SaleHistoryState) _then;

/// Create a copy of SaleHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? sales = null,Object? failure = freezed,Object? actionFailure = freezed,Object? lastUndone = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SaleHistoryStatus,sales: null == sales ? _self.sales : sales // ignore: cast_nullable_to_non_nullable
as List<Sale>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,lastUndone: freezed == lastUndone ? _self.lastUndone : lastUndone // ignore: cast_nullable_to_non_nullable
as Sale?,
  ));
}
/// Create a copy of SaleHistoryState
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
}/// Create a copy of SaleHistoryState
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
}/// Create a copy of SaleHistoryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleCopyWith<$Res>? get lastUndone {
    if (_self.lastUndone == null) {
    return null;
  }

  return $SaleCopyWith<$Res>(_self.lastUndone!, (value) {
    return _then(_self.copyWith(lastUndone: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaleHistoryState].
extension SaleHistoryStatePatterns on SaleHistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaleHistoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaleHistoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaleHistoryState value)  $default,){
final _that = this;
switch (_that) {
case _SaleHistoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaleHistoryState value)?  $default,){
final _that = this;
switch (_that) {
case _SaleHistoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SaleHistoryStatus status,  List<Sale> sales,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastUndone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaleHistoryState() when $default != null:
return $default(_that.status,_that.sales,_that.failure,_that.actionFailure,_that.lastUndone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SaleHistoryStatus status,  List<Sale> sales,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastUndone)  $default,) {final _that = this;
switch (_that) {
case _SaleHistoryState():
return $default(_that.status,_that.sales,_that.failure,_that.actionFailure,_that.lastUndone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SaleHistoryStatus status,  List<Sale> sales,  AppFailure? failure,  AppFailure? actionFailure,  Sale? lastUndone)?  $default,) {final _that = this;
switch (_that) {
case _SaleHistoryState() when $default != null:
return $default(_that.status,_that.sales,_that.failure,_that.actionFailure,_that.lastUndone);case _:
  return null;

}
}

}

/// @nodoc


class _SaleHistoryState extends SaleHistoryState {
  const _SaleHistoryState({this.status = SaleHistoryStatus.loading, final  List<Sale> sales = const <Sale>[], this.failure, this.actionFailure, this.lastUndone}): _sales = sales,super._();
  

/// Whether the history is still loading, ready, or failed to load.
@override@JsonKey() final  SaleHistoryStatus status;
/// Every recorded sale, newest first.
 final  List<Sale> _sales;
/// Every recorded sale, newest first.
@override@JsonKey() List<Sale> get sales {
  if (_sales is EqualUnmodifiableListView) return _sales;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sales);
}

/// Set when the history could not be read; the list is replaced by an
/// error view.
@override final  AppFailure? failure;
/// Set when an undo failed; shown once, then cleared.
@override final  AppFailure? actionFailure;
/// Set right after a sale was undone; shown once, then cleared.
@override final  Sale? lastUndone;

/// Create a copy of SaleHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleHistoryStateCopyWith<_SaleHistoryState> get copyWith => __$SaleHistoryStateCopyWithImpl<_SaleHistoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaleHistoryState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._sales, _sales)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.lastUndone, lastUndone) || other.lastUndone == lastUndone));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_sales),failure,actionFailure,lastUndone);

@override
String toString() {
  return 'SaleHistoryState(status: $status, sales: $sales, failure: $failure, actionFailure: $actionFailure, lastUndone: $lastUndone)';
}


}

/// @nodoc
abstract mixin class _$SaleHistoryStateCopyWith<$Res> implements $SaleHistoryStateCopyWith<$Res> {
  factory _$SaleHistoryStateCopyWith(_SaleHistoryState value, $Res Function(_SaleHistoryState) _then) = __$SaleHistoryStateCopyWithImpl;
@override @useResult
$Res call({
 SaleHistoryStatus status, List<Sale> sales, AppFailure? failure, AppFailure? actionFailure, Sale? lastUndone
});


@override $AppFailureCopyWith<$Res>? get failure;@override $AppFailureCopyWith<$Res>? get actionFailure;@override $SaleCopyWith<$Res>? get lastUndone;

}
/// @nodoc
class __$SaleHistoryStateCopyWithImpl<$Res>
    implements _$SaleHistoryStateCopyWith<$Res> {
  __$SaleHistoryStateCopyWithImpl(this._self, this._then);

  final _SaleHistoryState _self;
  final $Res Function(_SaleHistoryState) _then;

/// Create a copy of SaleHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? sales = null,Object? failure = freezed,Object? actionFailure = freezed,Object? lastUndone = freezed,}) {
  return _then(_SaleHistoryState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SaleHistoryStatus,sales: null == sales ? _self._sales : sales // ignore: cast_nullable_to_non_nullable
as List<Sale>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,lastUndone: freezed == lastUndone ? _self.lastUndone : lastUndone // ignore: cast_nullable_to_non_nullable
as Sale?,
  ));
}

/// Create a copy of SaleHistoryState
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
}/// Create a copy of SaleHistoryState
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
}/// Create a copy of SaleHistoryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleCopyWith<$Res>? get lastUndone {
    if (_self.lastUndone == null) {
    return null;
  }

  return $SaleCopyWith<$Res>(_self.lastUndone!, (value) {
    return _then(_self.copyWith(lastUndone: value));
  });
}
}

// dart format on
