import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Homepage/Domain/entity/account_details_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepository {
  Future<Either<Failures, List<AccountDetailsEntity>>> accountdetailsget();
}
