import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:monex/feature/Auth/Domain/entity/login_entity.dart';
import 'package:monex/feature/Auth/Domain/entity/signup_entity.dart';
import 'package:monex/feature/Auth/Domain/usecase/googlesignin_usecase.dart';
import 'package:monex/feature/Auth/Domain/usecase/login_usecase.dart';
import 'package:monex/feature/Auth/Domain/usecase/password_reset_usecase.dart';
import 'package:monex/feature/Auth/Domain/usecase/sign_up_usecase.dart';

part 'auth_state.dart';
part 'auth_event.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUpUsecase usecase;
  final LoginUsecase loginusecase;
  final PasswordResetUsecase passusecase;
  final GooglesigninUsecase googleSigninusecase;

  AuthBloc(
    this.usecase,
    this.loginusecase,
    this.passusecase,
    this.googleSigninusecase,
  ) : super(AuthState()) {
    on<SignupEvent>(_signup);
    on<LoginEvent>(_login);
    on<PasswordReset>(_emailpasswordreset);
    on<Googlesignin>(_googlesignin);
  }

  _signup(SignupEvent event, Emitter<AuthState> emit) async {
    if (state.statustype == Authtype.loading) {
      return;
    }
    print("after loading");
    emit(
      state.copyWith(
        statustype: Authtype.loading,
        wrktype: AuthWorkType.signup,
      ),
    );
    print("after loading");
    try {
      log("insde try");
      await usecase.SignupUseCase(event.entity);
      log("after usecase");
      emit(
        state.copyWith(
          statustype: Authtype.completed,
          wrktype: AuthWorkType.signup,
          msg: "Your account has been created successfully",
        ),
      );
    } catch (e) {
      print("inside error");
      emit(
        state.copyWith(
          statustype: Authtype.error,
          wrktype: AuthWorkType.signup,
          msg: e.toString(),
        ),
      );
    }
  }

  _login(LoginEvent event, Emitter<AuthState> emit) async {
    if (state.statustype == Authtype.loading) {
      return;
    }
    emit(
      state.copyWith(statustype: Authtype.loading, wrktype: AuthWorkType.login),
    );
    try {
      final loginresult = await loginusecase.Login(event.loginentity);
      print(loginresult);
      loginresult.fold(
        (_error) {
          log(_error.toString());
          emit(
            state.copyWith(
              statustype: Authtype.error,
              wrktype: AuthWorkType.login,
              msg: _error.message.toString(),
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              statustype: Authtype.completed,
              wrktype: AuthWorkType.login,
              msg: "Login successful!",
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          statustype: Authtype.error,
          wrktype: AuthWorkType.login,
          msg: e.toString(),
        ),
      );
    }
  }

  _emailpasswordreset(PasswordReset event, Emitter<AuthState> emit) async {
    if (state.statustype == Authtype.loading) {
      return;
    }
    emit(
      state.copyWith(
        statustype: Authtype.loading,
        wrktype: AuthWorkType.passwordreset,
      ),
    );
    try {
      final result = await passusecase.passwordreset(event.email);
      result.fold(
        (error) {
          emit(
            state.copyWith(
              statustype: Authtype.error,
              wrktype: AuthWorkType.passwordreset,
              msg: error.toString(),
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              statustype: Authtype.completed,
              wrktype: AuthWorkType.passwordreset,
              msg: "Password reset link sent",
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          statustype: Authtype.error,
          wrktype: AuthWorkType.passwordreset,
          msg: e.toString(),
        ),
      );
    }
  }

  _googlesignin(Googlesignin event, Emitter<AuthState> emit) async {
    if (state.statustype == Authtype.loading) {
      return;
    }
    emit(
      state.copyWith(
        statustype: Authtype.loading,
        wrktype: AuthWorkType.googleSignin,
      ),
    );
    try {
      final resut = await googleSigninusecase.googlesignin();
      resut.fold(
        (eror) {
          emit(
            state.copyWith(
              statustype: Authtype.error,
              wrktype: AuthWorkType.passwordreset,
              msg: eror.message.toString(),
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              statustype: Authtype.completed,
              wrktype: AuthWorkType.googleSignin,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          statustype: Authtype.error,
          wrktype: AuthWorkType.passwordreset,
          msg: e.toString(),
        ),
      );
    }
  }
}
