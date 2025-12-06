import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';
import '/app/core/modals/base_alert_popup/base_alert_popup_cubit.dart';

part 'project_delete_user_popup_state.dart';

part 'project_delete_user_popup_cubit.freezed.dart';

class ProjectDeleteUserPopupCubit
    extends BaseAlertPopupCubit<ProjectDeleteUserPopupState> {
  ProjectDeleteUserPopupCubit({required super.context})
      : super(initialState: ProjectDeleteUserPopupState.initial());


  @override
  void closePopup() {
    // TODO: implement closePopup
  }

  @override
  void openPopup() {
    emitState(state.copyWith(popupStatus: BooleanStatus.active));
  }

}
