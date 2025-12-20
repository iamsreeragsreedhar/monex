// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 Statetype get statetype; WorkType get worktype; List<AccountDetailsEntity> get dataList; String get msg; EntryType get checboxvalue;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.statetype, statetype) || other.statetype == statetype)&&(identical(other.worktype, worktype) || other.worktype == worktype)&&const DeepCollectionEquality().equals(other.dataList, dataList)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.checboxvalue, checboxvalue) || other.checboxvalue == checboxvalue));
}


@override
int get hashCode => Object.hash(runtimeType,statetype,worktype,const DeepCollectionEquality().hash(dataList),msg,checboxvalue);

@override
String toString() {
  return 'HomeState(statetype: $statetype, worktype: $worktype, dataList: $dataList, msg: $msg, checboxvalue: $checboxvalue)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 Statetype statetype, WorkType worktype, List<AccountDetailsEntity> dataList, String msg, EntryType checboxvalue
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statetype = null,Object? worktype = null,Object? dataList = null,Object? msg = null,Object? checboxvalue = null,}) {
  return _then(_self.copyWith(
statetype: null == statetype ? _self.statetype : statetype // ignore: cast_nullable_to_non_nullable
as Statetype,worktype: null == worktype ? _self.worktype : worktype // ignore: cast_nullable_to_non_nullable
as WorkType,dataList: null == dataList ? _self.dataList : dataList // ignore: cast_nullable_to_non_nullable
as List<AccountDetailsEntity>,msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,checboxvalue: null == checboxvalue ? _self.checboxvalue : checboxvalue // ignore: cast_nullable_to_non_nullable
as EntryType,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Statetype statetype,  WorkType worktype,  List<AccountDetailsEntity> dataList,  String msg,  EntryType checboxvalue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.statetype,_that.worktype,_that.dataList,_that.msg,_that.checboxvalue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Statetype statetype,  WorkType worktype,  List<AccountDetailsEntity> dataList,  String msg,  EntryType checboxvalue)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.statetype,_that.worktype,_that.dataList,_that.msg,_that.checboxvalue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Statetype statetype,  WorkType worktype,  List<AccountDetailsEntity> dataList,  String msg,  EntryType checboxvalue)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.statetype,_that.worktype,_that.dataList,_that.msg,_that.checboxvalue);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({this.statetype = Statetype.none, this.worktype = WorkType.none, final  List<AccountDetailsEntity> dataList = const [], this.msg = '', this.checboxvalue = EntryType.income}): _dataList = dataList;
  

@override@JsonKey() final  Statetype statetype;
@override@JsonKey() final  WorkType worktype;
 final  List<AccountDetailsEntity> _dataList;
@override@JsonKey() List<AccountDetailsEntity> get dataList {
  if (_dataList is EqualUnmodifiableListView) return _dataList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dataList);
}

@override@JsonKey() final  String msg;
@override@JsonKey() final  EntryType checboxvalue;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.statetype, statetype) || other.statetype == statetype)&&(identical(other.worktype, worktype) || other.worktype == worktype)&&const DeepCollectionEquality().equals(other._dataList, _dataList)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.checboxvalue, checboxvalue) || other.checboxvalue == checboxvalue));
}


@override
int get hashCode => Object.hash(runtimeType,statetype,worktype,const DeepCollectionEquality().hash(_dataList),msg,checboxvalue);

@override
String toString() {
  return 'HomeState(statetype: $statetype, worktype: $worktype, dataList: $dataList, msg: $msg, checboxvalue: $checboxvalue)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 Statetype statetype, WorkType worktype, List<AccountDetailsEntity> dataList, String msg, EntryType checboxvalue
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statetype = null,Object? worktype = null,Object? dataList = null,Object? msg = null,Object? checboxvalue = null,}) {
  return _then(_HomeState(
statetype: null == statetype ? _self.statetype : statetype // ignore: cast_nullable_to_non_nullable
as Statetype,worktype: null == worktype ? _self.worktype : worktype // ignore: cast_nullable_to_non_nullable
as WorkType,dataList: null == dataList ? _self._dataList : dataList // ignore: cast_nullable_to_non_nullable
as List<AccountDetailsEntity>,msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,checboxvalue: null == checboxvalue ? _self.checboxvalue : checboxvalue // ignore: cast_nullable_to_non_nullable
as EntryType,
  ));
}


}

/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetAccountdetails value)?  getAccountdetails,TResult Function( CheckBoxEntry value)?  checkBoxEntry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetAccountdetails() when getAccountdetails != null:
return getAccountdetails(_that);case CheckBoxEntry() when checkBoxEntry != null:
return checkBoxEntry(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetAccountdetails value)  getAccountdetails,required TResult Function( CheckBoxEntry value)  checkBoxEntry,}){
final _that = this;
switch (_that) {
case GetAccountdetails():
return getAccountdetails(_that);case CheckBoxEntry():
return checkBoxEntry(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetAccountdetails value)?  getAccountdetails,TResult? Function( CheckBoxEntry value)?  checkBoxEntry,}){
final _that = this;
switch (_that) {
case GetAccountdetails() when getAccountdetails != null:
return getAccountdetails(_that);case CheckBoxEntry() when checkBoxEntry != null:
return checkBoxEntry(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getAccountdetails,TResult Function( EntryType type)?  checkBoxEntry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetAccountdetails() when getAccountdetails != null:
return getAccountdetails();case CheckBoxEntry() when checkBoxEntry != null:
return checkBoxEntry(_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getAccountdetails,required TResult Function( EntryType type)  checkBoxEntry,}) {final _that = this;
switch (_that) {
case GetAccountdetails():
return getAccountdetails();case CheckBoxEntry():
return checkBoxEntry(_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getAccountdetails,TResult? Function( EntryType type)?  checkBoxEntry,}) {final _that = this;
switch (_that) {
case GetAccountdetails() when getAccountdetails != null:
return getAccountdetails();case CheckBoxEntry() when checkBoxEntry != null:
return checkBoxEntry(_that.type);case _:
  return null;

}
}

}

/// @nodoc


class GetAccountdetails implements HomeEvent {
  const GetAccountdetails();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAccountdetails);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.getAccountdetails()';
}


}




/// @nodoc


class CheckBoxEntry implements HomeEvent {
  const CheckBoxEntry(this.type);
  

 final  EntryType type;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckBoxEntryCopyWith<CheckBoxEntry> get copyWith => _$CheckBoxEntryCopyWithImpl<CheckBoxEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckBoxEntry&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,type);

@override
String toString() {
  return 'HomeEvent.checkBoxEntry(type: $type)';
}


}

/// @nodoc
abstract mixin class $CheckBoxEntryCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $CheckBoxEntryCopyWith(CheckBoxEntry value, $Res Function(CheckBoxEntry) _then) = _$CheckBoxEntryCopyWithImpl;
@useResult
$Res call({
 EntryType type
});




}
/// @nodoc
class _$CheckBoxEntryCopyWithImpl<$Res>
    implements $CheckBoxEntryCopyWith<$Res> {
  _$CheckBoxEntryCopyWithImpl(this._self, this._then);

  final CheckBoxEntry _self;
  final $Res Function(CheckBoxEntry) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(CheckBoxEntry(
null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,
  ));
}


}

// dart format on
