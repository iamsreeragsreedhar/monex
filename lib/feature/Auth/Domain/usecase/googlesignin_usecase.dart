import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Auth/Domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';

class GooglesigninUsecase {
  final AuthRepository authrepo;

  GooglesigninUsecase({required this.authrepo});

  Future<Either<Failures, void>> googlesignin() {
    return authrepo.googleSignIn();
  }
}
