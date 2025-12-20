part of 'addaccount_bloc.dart';

@freezed
abstract class AddaccountEvent with _$AddaccountEvent {
  const factory AddaccountEvent.insertaacountdetail(AccountEntity entity) = Insertaacountdetail;
}
