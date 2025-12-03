import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Auth/Data/datasource/auth_source.dart';
import 'package:monex/feature/Auth/Data/model/login_model.dart';
import 'package:monex/feature/Auth/Data/model/signup_model.dart';
import 'package:monex/feature/Auth/Domain/entity/login_entity.dart';
import 'package:monex/feature/Auth/Domain/entity/signup_entity.dart';
import 'package:monex/feature/Auth/Domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupRepoImpl implements AuthRepository {
  final AuthSource datasource;

  SignupRepoImpl({required this.datasource});
  @override
  Future<void> signUp(SignupEntity entity) async {
    try {
      final model = Signupmodel(
        username: entity.username,
        email: entity.email,
        password: entity.password,
        confirmpass: entity.confirmpass,
        phone: entity.phone,
      );
      final result = await datasource.signUp(model);
    } on FirebaseAuthException catch (e) {
      throw (e.message ?? "Auth failed");
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<Either<Failures, UserModel>> login(LoginEntity entity) async {
    final user = LoginModel(
      email: entity.email,
      password: entity.password,
      usermodel: entity.userentity,
    );
    try {
      final loginresult = await datasource.Login(user);
      return Right(loginresult);
    } catch (e) {
      print("inside this catch ");
      return Left(Failures(message: e.toString()));
    }
  }

  @override
  Future<Either<Failures, void>> passwordrest(String email) async {
    try {
      final passwordresetResult = await datasource.Resetpassword(email);
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(Failures(message: e.toString()));
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }

  @override
  Future<Either<Failures, void>> googleSignIn() async {
    try {
      await datasource.GoogleSignin();
      return right(null);
    } on FirebaseAuthException catch (e) {
      return Left(Failures(message: e.toString()));
    } catch (e) {
      throw Left(Failures(message: e.toString()));
    }
  }
}
