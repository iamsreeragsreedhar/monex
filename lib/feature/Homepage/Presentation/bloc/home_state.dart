part of 'home_bloc.dart';

enum Statetype { none, loading, completed, error }

enum WorkType { none, accountdetailsget }
enum EntryType { none,income, expense }

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(Statetype.none) Statetype statetype,
    @Default(WorkType.none) WorkType worktype,
    @Default([]) List<AccountDetailsEntity> dataList,
    @Default('')String msg,
    @Default(EntryType.income)EntryType checboxvalue
  }) = _HomeState;
}
