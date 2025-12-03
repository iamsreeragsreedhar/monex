import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Auth/Domain/entity/login_entity.dart';
import 'package:monex/feature/Auth/Domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';

 class LoginUsecase {
  final AuthRepository repo;
  LoginUsecase({required this.repo});
  Future<Either<Failures, UserEntity>> Login(LoginEntity entity) {
    return repo.login(entity);
  }
}
