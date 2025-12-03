// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {

// @Default(false) bool isloading,
// @Default(false) bool issuccess,
// @Default(false) bool iserror,
 String get msg; Authtype get statustype; AuthWorkType get wrktype; UserEntity? get userdetails;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.statustype, statustype) || other.statustype == statustype)&&(identical(other.wrktype, wrktype) || other.wrktype == wrktype)&&(identical(other.userdetails, userdetails) || other.userdetails == userdetails));
}


@override
int get hashCode => Object.hash(runtimeType,msg,statustype,wrktype,userdetails);

@override
String toString() {
  return 'AuthState(msg: $msg, statustype: $statustype, wrktype: $wrktype, userdetails: $userdetails)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 String msg, Authtype statustype, AuthWorkType wrktype, UserEntity? userdetails
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? msg = null,Object? statustype = null,Object? wrktype = null,Object? userdetails = freezed,}) {
  return _then(_self.copyWith(
msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,statustype: null == statustype ? _self.statustype : statustype // ignore: cast_nullable_to_non_nullable
as Authtype,wrktype: null == wrktype ? _self.wrktype : wrktype // ignore: cast_nullable_to_non_nullable
as AuthWorkType,userdetails: freezed == userdetails ? _self.userdetails : userdetails // ignore: cast_nullable_to_non_nullable
as UserEntity?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String msg,  Authtype statustype,  AuthWorkType wrktype,  UserEntity? userdetails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.msg,_that.statustype,_that.wrktype,_that.userdetails);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String msg,  Authtype statustype,  AuthWorkType wrktype,  UserEntity? userdetails)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.msg,_that.statustype,_that.wrktype,_that.userdetails);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String msg,  Authtype statustype,  AuthWorkType wrktype,  UserEntity? userdetails)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.msg,_that.statustype,_that.wrktype,_that.userdetails);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
   _AuthState({this.msg = '', this.statustype = Authtype.none, this.wrktype = AuthWorkType.none, this.userdetails});
  

// @Default(false) bool isloading,
// @Default(false) bool issuccess,
// @Default(false) bool iserror,
@override@JsonKey() final  String msg;
@override@JsonKey() final  Authtype statustype;
@override@JsonKey() final  AuthWorkType wrktype;
@override final  UserEntity? userdetails;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.statustype, statustype) || other.statustype == statustype)&&(identical(other.wrktype, wrktype) || other.wrktype == wrktype)&&(identical(other.userdetails, userdetails) || other.userdetails == userdetails));
}


@override
int get hashCode => Object.hash(runtimeType,msg,statustype,wrktype,userdetails);

@override
String toString() {
  return 'AuthState(msg: $msg, statustype: $statustype, wrktype: $wrktype, userdetails: $userdetails)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 String msg, Authtype statustype, AuthWorkType wrktype, UserEntity? userdetails
});




}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? msg = null,Object? statustype = null,Object? wrktype = null,Object? userdetails = freezed,}) {
  return _then(_AuthState(
msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,statustype: null == statustype ? _self.statustype : statustype // ignore: cast_nullable_to_non_nullable
as Authtype,wrktype: null == wrktype ? _self.wrktype : wrktype // ignore: cast_nullable_to_non_nullable
as AuthWorkType,userdetails: freezed == userdetails ? _self.userdetails : userdetails // ignore: cast_nullable_to_non_nullable
as UserEntity?,
  ));
}


}

/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SignupEvent value)?  signupEvent,TResult Function( LoginEvent value)?  loginEvent,TResult Function( PasswordReset value)?  passwordReset,TResult Function( Googlesignin value)?  googlesignin,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SignupEvent() when signupEvent != null:
return signupEvent(_that);case LoginEvent() when loginEvent != null:
return loginEvent(_that);case PasswordReset() when passwordReset != null:
return passwordReset(_that);case Googlesignin() when googlesignin != null:
return googlesignin(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SignupEvent value)  signupEvent,required TResult Function( LoginEvent value)  loginEvent,required TResult Function( PasswordReset value)  passwordReset,required TResult Function( Googlesignin value)  googlesignin,}){
final _that = this;
switch (_that) {
case SignupEvent():
return signupEvent(_that);case LoginEvent():
return loginEvent(_that);case PasswordReset():
return passwordReset(_that);case Googlesignin():
return googlesignin(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SignupEvent value)?  signupEvent,TResult? Function( LoginEvent value)?  loginEvent,TResult? Function( PasswordReset value)?  passwordReset,TResult? Function( Googlesignin value)?  googlesignin,}){
final _that = this;
switch (_that) {
case SignupEvent() when signupEvent != null:
return signupEvent(_that);case LoginEvent() when loginEvent != null:
return loginEvent(_that);case PasswordReset() when passwordReset != null:
return passwordReset(_that);case Googlesignin() when googlesignin != null:
return googlesignin(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SignupEntity entity)?  signupEvent,TResult Function( LoginEntity loginentity)?  loginEvent,TResult Function( dynamic email)?  passwordReset,TResult Function()?  googlesignin,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SignupEvent() when signupEvent != null:
return signupEvent(_that.entity);case LoginEvent() when loginEvent != null:
return loginEvent(_that.loginentity);case PasswordReset() when passwordReset != null:
return passwordReset(_that.email);case Googlesignin() when googlesignin != null:
return googlesignin();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SignupEntity entity)  signupEvent,required TResult Function( LoginEntity loginentity)  loginEvent,required TResult Function( dynamic email)  passwordReset,required TResult Function()  googlesignin,}) {final _that = this;
switch (_that) {
case SignupEvent():
return signupEvent(_that.entity);case LoginEvent():
return loginEvent(_that.loginentity);case PasswordReset():
return passwordReset(_that.email);case Googlesignin():
return googlesignin();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SignupEntity entity)?  signupEvent,TResult? Function( LoginEntity loginentity)?  loginEvent,TResult? Function( dynamic email)?  passwordReset,TResult? Function()?  googlesignin,}) {final _that = this;
switch (_that) {
case SignupEvent() when signupEvent != null:
return signupEvent(_that.entity);case LoginEvent() when loginEvent != null:
return loginEvent(_that.loginentity);case PasswordReset() when passwordReset != null:
return passwordReset(_that.email);case Googlesignin() when googlesignin != null:
return googlesignin();case _:
  return null;

}
}

}

/// @nodoc


class SignupEvent implements AuthEvent {
   SignupEvent(this.entity);
  

 final  SignupEntity entity;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupEventCopyWith<SignupEvent> get copyWith => _$SignupEventCopyWithImpl<SignupEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupEvent&&(identical(other.entity, entity) || other.entity == entity));
}


@override
int get hashCode => Object.hash(runtimeType,entity);

@override
String toString() {
  return 'AuthEvent.signupEvent(entity: $entity)';
}


}

/// @nodoc
abstract mixin class $SignupEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SignupEventCopyWith(SignupEvent value, $Res Function(SignupEvent) _then) = _$SignupEventCopyWithImpl;
@useResult
$Res call({
 SignupEntity entity
});




}
/// @nodoc
class _$SignupEventCopyWithImpl<$Res>
    implements $SignupEventCopyWith<$Res> {
  _$SignupEventCopyWithImpl(this._self, this._then);

  final SignupEvent _self;
  final $Res Function(SignupEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = null,}) {
  return _then(SignupEvent(
null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as SignupEntity,
  ));
}


}

/// @nodoc


class LoginEvent implements AuthEvent {
   LoginEvent(this.loginentity);
  

 final  LoginEntity loginentity;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginEventCopyWith<LoginEvent> get copyWith => _$LoginEventCopyWithImpl<LoginEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent&&(identical(other.loginentity, loginentity) || other.loginentity == loginentity));
}


@override
int get hashCode => Object.hash(runtimeType,loginentity);

@override
String toString() {
  return 'AuthEvent.loginEvent(loginentity: $loginentity)';
}


}

/// @nodoc
abstract mixin class $LoginEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $LoginEventCopyWith(LoginEvent value, $Res Function(LoginEvent) _then) = _$LoginEventCopyWithImpl;
@useResult
$Res call({
 LoginEntity loginentity
});




}
/// @nodoc
class _$LoginEventCopyWithImpl<$Res>
    implements $LoginEventCopyWith<$Res> {
  _$LoginEventCopyWithImpl(this._self, this._then);

  final LoginEvent _self;
  final $Res Function(LoginEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? loginentity = null,}) {
  return _then(LoginEvent(
null == loginentity ? _self.loginentity : loginentity // ignore: cast_nullable_to_non_nullable
as LoginEntity,
  ));
}


}

/// @nodoc


class PasswordReset implements AuthEvent {
   PasswordReset(this.email);
  

 final  dynamic email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordResetCopyWith<PasswordReset> get copyWith => _$PasswordResetCopyWithImpl<PasswordReset>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordReset&&const DeepCollectionEquality().equals(other.email, email));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(email));

@override
String toString() {
  return 'AuthEvent.passwordReset(email: $email)';
}


}

/// @nodoc
abstract mixin class $PasswordResetCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $PasswordResetCopyWith(PasswordReset value, $Res Function(PasswordReset) _then) = _$PasswordResetCopyWithImpl;
@useResult
$Res call({
 dynamic email
});




}
/// @nodoc
class _$PasswordResetCopyWithImpl<$Res>
    implements $PasswordResetCopyWith<$Res> {
  _$PasswordResetCopyWithImpl(this._self, this._then);

  final PasswordReset _self;
  final $Res Function(PasswordReset) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = freezed,}) {
  return _then(PasswordReset(
freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class Googlesignin implements AuthEvent {
   Googlesignin();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Googlesignin);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.googlesignin()';
}


}




// dart format on
