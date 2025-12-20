import 'package:monex/core/failures/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:monex/feature/Addacount/Data/model/account_model.dart';
import 'package:monex/feature/Addacount/Domain/entity/account_entity.dart';
import 'package:monex/feature/Addacount/Domain/repository/add_account_repository.dart';

class AddAccountUsecase {
  final AddAccountRepository addaccountrepo;

  AddAccountUsecase({required this.addaccountrepo});
  Future<Either<Failures, void>> addaccount(AccountEntity entity) async {
    final account = AccountModel(
      name: entity.name,
      amount: entity.amount,
      description: entity.description,
    );
    return addaccountrepo.addaccount(entity);
  }
}
