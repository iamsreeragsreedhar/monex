// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'addaccount_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddaccountState {

 LoadingTypes get loadingtype; Wrktype get wrktype; String get message;
/// Create a copy of AddaccountState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddaccountStateCopyWith<AddaccountState> get copyWith => _$AddaccountStateCopyWithImpl<AddaccountState>(this as AddaccountState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddaccountState&&(identical(other.loadingtype, loadingtype) || other.loadingtype == loadingtype)&&(identical(other.wrktype, wrktype) || other.wrktype == wrktype)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,loadingtype,wrktype,message);

@override
String toString() {
  return 'AddaccountState(loadingtype: $loadingtype, wrktype: $wrktype, message: $message)';
}


}

/// @nodoc
abstract mixin class $AddaccountStateCopyWith<$Res>  {
  factory $AddaccountStateCopyWith(AddaccountState value, $Res Function(AddaccountState) _then) = _$AddaccountStateCopyWithImpl;
@useResult
$Res call({
 LoadingTypes loadingtype, Wrktype wrktype, String message
});




}
/// @nodoc
class _$AddaccountStateCopyWithImpl<$Res>
    implements $AddaccountStateCopyWith<$Res> {
  _$AddaccountStateCopyWithImpl(this._self, this._then);

  final AddaccountState _self;
  final $Res Function(AddaccountState) _then;

/// Create a copy of AddaccountState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingtype = null,Object? wrktype = null,Object? message = null,}) {
  return _then(_self.copyWith(
loadingtype: null == loadingtype ? _self.loadingtype : loadingtype // ignore: cast_nullable_to_non_nullable
as LoadingTypes,wrktype: null == wrktype ? _self.wrktype : wrktype // ignore: cast_nullable_to_non_nullable
as Wrktype,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AddaccountState].
extension AddaccountStatePatterns on AddaccountState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddaccountState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddaccountState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddaccountState value)  $default,){
final _that = this;
switch (_that) {
case _AddaccountState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddaccountState value)?  $default,){
final _that = this;
switch (_that) {
case _AddaccountState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadingTypes loadingtype,  Wrktype wrktype,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddaccountState() when $default != null:
return $default(_that.loadingtype,_that.wrktype,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadingTypes loadingtype,  Wrktype wrktype,  String message)  $default,) {final _that = this;
switch (_that) {
case _AddaccountState():
return $default(_that.loadingtype,_that.wrktype,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadingTypes loadingtype,  Wrktype wrktype,  String message)?  $default,) {final _that = this;
switch (_that) {
case _AddaccountState() when $default != null:
return $default(_that.loadingtype,_that.wrktype,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _AddaccountState implements AddaccountState {
  const _AddaccountState({this.loadingtype = LoadingTypes.none, this.wrktype = Wrktype.none, this.message = ""});
  

@override@JsonKey() final  LoadingTypes loadingtype;
@override@JsonKey() final  Wrktype wrktype;
@override@JsonKey() final  String message;

/// Create a copy of AddaccountState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddaccountStateCopyWith<_AddaccountState> get copyWith => __$AddaccountStateCopyWithImpl<_AddaccountState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddaccountState&&(identical(other.loadingtype, loadingtype) || other.loadingtype == loadingtype)&&(identical(other.wrktype, wrktype) || other.wrktype == wrktype)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,loadingtype,wrktype,message);

@override
String toString() {
  return 'AddaccountState(loadingtype: $loadingtype, wrktype: $wrktype, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AddaccountStateCopyWith<$Res> implements $AddaccountStateCopyWith<$Res> {
  factory _$AddaccountStateCopyWith(_AddaccountState value, $Res Function(_AddaccountState) _then) = __$AddaccountStateCopyWithImpl;
@override @useResult
$Res call({
 LoadingTypes loadingtype, Wrktype wrktype, String message
});




}
/// @nodoc
class __$AddaccountStateCopyWithImpl<$Res>
    implements _$AddaccountStateCopyWith<$Res> {
  __$AddaccountStateCopyWithImpl(this._self, this._then);

  final _AddaccountState _self;
  final $Res Function(_AddaccountState) _then;

/// Create a copy of AddaccountState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingtype = null,Object? wrktype = null,Object? message = null,}) {
  return _then(_AddaccountState(
loadingtype: null == loadingtype ? _self.loadingtype : loadingtype // ignore: cast_nullable_to_non_nullable
as LoadingTypes,wrktype: null == wrktype ? _self.wrktype : wrktype // ignore: cast_nullable_to_non_nullable
as Wrktype,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AddaccountEvent {

 AccountEntity get entity;
/// Create a copy of AddaccountEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddaccountEventCopyWith<AddaccountEvent> get copyWith => _$AddaccountEventCopyWithImpl<AddaccountEvent>(this as AddaccountEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddaccountEvent&&(identical(other.entity, entity) || other.entity == entity));
}


@override
int get hashCode => Object.hash(runtimeType,entity);

@override
String toString() {
  return 'AddaccountEvent(entity: $entity)';
}


}

/// @nodoc
abstract mixin class $AddaccountEventCopyWith<$Res>  {
  factory $AddaccountEventCopyWith(AddaccountEvent value, $Res Function(AddaccountEvent) _then) = _$AddaccountEventCopyWithImpl;
@useResult
$Res call({
 AccountEntity entity
});




}
/// @nodoc
class _$AddaccountEventCopyWithImpl<$Res>
    implements $AddaccountEventCopyWith<$Res> {
  _$AddaccountEventCopyWithImpl(this._self, this._then);

  final AddaccountEvent _self;
  final $Res Function(AddaccountEvent) _then;

/// Create a copy of AddaccountEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entity = null,}) {
  return _then(_self.copyWith(
entity: null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as AccountEntity,
  ));
}

}


/// Adds pattern-matching-related methods to [AddaccountEvent].
extension AddaccountEventPatterns on AddaccountEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Insertaacountdetail value)?  insertaacountdetail,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Insertaacountdetail() when insertaacountdetail != null:
return insertaacountdetail(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Insertaacountdetail value)  insertaacountdetail,}){
final _that = this;
switch (_that) {
case Insertaacountdetail():
return insertaacountdetail(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Insertaacountdetail value)?  insertaacountdetail,}){
final _that = this;
switch (_that) {
case Insertaacountdetail() when insertaacountdetail != null:
return insertaacountdetail(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AccountEntity entity)?  insertaacountdetail,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Insertaacountdetail() when insertaacountdetail != null:
return insertaacountdetail(_that.entity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AccountEntity entity)  insertaacountdetail,}) {final _that = this;
switch (_that) {
case Insertaacountdetail():
return insertaacountdetail(_that.entity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AccountEntity entity)?  insertaacountdetail,}) {final _that = this;
switch (_that) {
case Insertaacountdetail() when insertaacountdetail != null:
return insertaacountdetail(_that.entity);case _:
  return null;

}
}

}

/// @nodoc


class Insertaacountdetail implements AddaccountEvent {
  const Insertaacountdetail(this.entity);
  

@override final  AccountEntity entity;

/// Create a copy of AddaccountEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsertaacountdetailCopyWith<Insertaacountdetail> get copyWith => _$InsertaacountdetailCopyWithImpl<Insertaacountdetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Insertaacountdetail&&(identical(other.entity, entity) || other.entity == entity));
}


@override
int get hashCode => Object.hash(runtimeType,entity);

@override
String toString() {
  return 'AddaccountEvent.insertaacountdetail(entity: $entity)';
}


}

/// @nodoc
abstract mixin class $InsertaacountdetailCopyWith<$Res> implements $AddaccountEventCopyWith<$Res> {
  factory $InsertaacountdetailCopyWith(Insertaacountdetail value, $Res Function(Insertaacountdetail) _then) = _$InsertaacountdetailCopyWithImpl;
@override @useResult
$Res call({
 AccountEntity entity
});




}
/// @nodoc
class _$InsertaacountdetailCopyWithImpl<$Res>
    implements $InsertaacountdetailCopyWith<$Res> {
  _$InsertaacountdetailCopyWithImpl(this._self, this._then);

  final Insertaacountdetail _self;
  final $Res Function(Insertaacountdetail) _then;

/// Create a copy of AddaccountEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entity = null,}) {
  return _then(Insertaacountdetail(
null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as AccountEntity,
  ));
}


}

// dart format on
