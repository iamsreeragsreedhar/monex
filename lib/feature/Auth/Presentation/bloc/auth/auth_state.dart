part of 'auth_bloc.dart';

enum Authtype { none, loading, completed, error }

enum AuthWorkType { none, signup, login, signin,passwordreset,googleSignin }

@freezed
abstract class AuthState with _$AuthState {
  factory AuthState({
    // @Default(false) bool isloading,
    // @Default(false) bool issuccess,
    // @Default(false) bool iserror,
    @Default('') String msg,
    @Default(Authtype.none) Authtype statustype,
    @Default(AuthWorkType.none) AuthWorkType wrktype,
    UserEntity? userdetails
  }) = _AuthState;
}
