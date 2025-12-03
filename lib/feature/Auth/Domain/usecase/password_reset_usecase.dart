import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Auth/Domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';

class PasswordResetUsecase {
  final AuthRepository repo;

  PasswordResetUsecase({required this.repo});

  Future<Either<Failures, void>> passwordreset(String email) {
    return repo.passwordrest(email);
  }
}
