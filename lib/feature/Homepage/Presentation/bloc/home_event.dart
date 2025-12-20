part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.getAccountdetails() =GetAccountdetails;
  const factory HomeEvent.checkBoxEntry( EntryType type) =CheckBoxEntry;
}