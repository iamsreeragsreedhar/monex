import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:monex/feature/Addacount/Presentation/bloc/addaccount/addaccount_bloc.dart';
import 'package:monex/feature/Homepage/Domain/entity/account_details_entity.dart';
import 'package:monex/feature/Homepage/Domain/usecase/account_detail_usecase.dart';

part 'home_state.dart';
part 'home_event.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final AccountDetailUsecase usecase;
  HomeBloc(this.usecase) : super(const HomeState()) {
    on<GetAccountdetails>(_getacntdetails);
    on<CheckBoxEntry>(_checkboxclicked);
  }

  _getacntdetails(GetAccountdetails event, Emitter<HomeState> emit) async {
    emit(
      state.copyWith(
        statetype: Statetype.loading,
        worktype: WorkType.accountdetailsget,
      ),
    );
    try {
      final result = await usecase.accountDeatilsGet();
      result.fold(
        (error) {
          print("inside the error");
          emit(
            state.copyWith(
              statetype: Statetype.error,
              worktype: WorkType.accountdetailsget,
              msg: error.toString(),
            ),
          );
        },
        (data) {
          print("inside the data");
          emit(
            state.copyWith(
              statetype: Statetype.completed,
              worktype: WorkType.accountdetailsget,
              dataList: data,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          statetype: Statetype.error,
          worktype: WorkType.accountdetailsget,
          msg: e.toString(),
        ),
      );
    }
  }

  _checkboxclicked(CheckBoxEntry event, Emitter<HomeState> emit) async {
    emit(state.copyWith(checboxvalue: event.type));
  }
}
