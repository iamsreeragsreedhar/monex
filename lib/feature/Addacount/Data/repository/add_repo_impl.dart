import 'package:dartz/dartz.dart';
import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Addacount/Data/datasouce/add_acount_souce.dart';
import 'package:monex/feature/Addacount/Data/model/account_model.dart';
import 'package:monex/feature/Addacount/Domain/entity/account_entity.dart';
import 'package:monex/feature/Addacount/Domain/repository/add_account_repository.dart';

class AddRepoImpl extends AddAccountRepository {
  final AddAcountSouce datasource;

  AddRepoImpl({required this.datasource});
  @override
  Future<Either<Failures, void>> addaccount(AccountEntity entity) async {
    try {
      final account = AccountModel(
        name: entity.name,
        amount: entity.amount,
        description: entity.description,
      );
      final result = await datasource.addaccount(account);
      return Right(null);
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
