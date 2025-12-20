import 'package:monex/core/failures/failures.dart';
import 'package:monex/feature/Homepage/Data/datasource/home_source.dart';
import 'package:monex/feature/Homepage/Domain/entity/account_details_entity.dart';
import 'package:monex/feature/Homepage/Domain/repository/account_detail_repository.dart';
import 'package:dartz/dartz.dart';

class HomeRepoImpl extends HomeRepository {
  final HomeSource source;

  HomeRepoImpl({required this.source});
  @override
  Future<Either<Failures, List<AccountDetailsEntity>>>
  accountdetailsget() async {
    try {
      final data = await source.getAcountdDetail();
      return Right(data);
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
