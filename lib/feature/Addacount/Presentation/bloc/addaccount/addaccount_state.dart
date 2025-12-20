part of 'addaccount_bloc.dart';

enum LoadingTypes { none, error, loading, completed }

enum Wrktype { none, insert }

@freezed
abstract class AddaccountState with _$AddaccountState {
  const factory AddaccountState({
    @Default(LoadingTypes.none) LoadingTypes loadingtype,
    @Default(Wrktype.none) Wrktype wrktype,
    @Default("") String message,
  }) = _AddaccountState;
}
