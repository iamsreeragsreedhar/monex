part of 'auth_bloc.dart';

@freezed
abstract class AuthEvent with _$AuthEvent {
  factory AuthEvent.signupEvent(SignupEntity entity)=SignupEvent;
  factory AuthEvent.loginEvent(LoginEntity loginentity)=LoginEvent;
  factory AuthEvent.passwordReset(email)=PasswordReset;
  factory AuthEvent.googlesignin()=Googlesignin;

}