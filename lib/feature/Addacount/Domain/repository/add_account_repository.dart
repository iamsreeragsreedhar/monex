import 'package:monex/core/failures/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:monex/feature/Addacount/Domain/entity/account_entity.dart';

abstract class AddAccountRepository {
  Future<Either<Failures,void>> addaccount(AccountEntity entity );
}