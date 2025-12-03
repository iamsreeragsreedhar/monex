import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Auth/Data/model/login_model.dart';
import 'package:monex/feature/Auth/Domain/entity/login_entity.dart';
import 'package:monex/feature/Auth/Domain/entity/signup_entity.dart';
import'package:dartz/dartz.dart';

 abstract class AuthRepository {
  Future<void>signUp(SignupEntity entity);
  Future<Either<Failures,UserModel>>login(LoginEntity entity);
  Future<Either<Failures,void>>passwordrest(String email);
  Future<Either<Failures,void>>googleSignIn();



}