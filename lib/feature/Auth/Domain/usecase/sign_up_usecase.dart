import 'package:monex/feature/Auth/Domain/entity/signup_entity.dart';
import 'package:monex/feature/Auth/Domain/repository/auth_repository.dart';

class SignUpUsecase {
  final AuthRepository repo;

  SignUpUsecase({required this.repo});
  Future<void> SignupUseCase(SignupEntity entity) async {
    return repo.signUp(entity);
  }
}
