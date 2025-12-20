import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:monex/feature/Addacount/Domain/entity/account_entity.dart';
import 'package:monex/feature/Addacount/Domain/usecase/add_account_usecase.dart';
import 'package:monex/feature/Auth/Presentation/bloc/auth/auth_bloc.dart';

part 'addaccount_state.dart';
part 'addaccount_event.dart';
part 'addaccount_bloc.freezed.dart';

class AddaccountBloc extends Bloc<AddaccountEvent, AddaccountState> {
  
  final AddAccountUsecase usecase;
  AddaccountBloc(this.usecase) : super(const AddaccountState()) {
    on<Insertaacountdetail>(_accountdetailinsert);
  }

  _accountdetailinsert(
    Insertaacountdetail event,
    Emitter<AddaccountState> emit,
  ) async {
    emit(
      state.copyWith(
        loadingtype: LoadingTypes.loading,
        wrktype: Wrktype.insert,
      ),
    );
    try {
      final result = await usecase.addaccount(event.entity);
      result.fold(
        (error) {
          emit(
            state.copyWith(
              loadingtype: LoadingTypes.error,
              wrktype: Wrktype.insert,
              message: error.toString(),
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              loadingtype: LoadingTypes.completed,
              wrktype: Wrktype.insert,
              message: "Your account was created successfully",
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          loadingtype: LoadingTypes.error,
          wrktype: Wrktype.insert,
          message: e.toString(),
        ),
      );
    }
  }
}
