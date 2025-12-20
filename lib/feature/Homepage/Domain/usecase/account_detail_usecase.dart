import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Homepage/Domain/entity/account_details_entity.dart';
import 'package:monex/feature/Homepage/Domain/repository/account_detail_repository.dart';
import 'package:dartz/dartz.dart';

class AccountDetailUsecase {
  final HomeRepository repo;

  AccountDetailUsecase({required this.repo});

  Future<Either<Failures, List<AccountDetailsEntity>>> accountDeatilsGet() {
    return repo.accountdetailsget();
  }
}
