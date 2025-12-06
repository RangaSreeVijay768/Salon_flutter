part of 'project_update_employee_popup_cubit.dart';

@freezed
abstract class ProjectUpdateEmployeePopupState
    with _$ProjectUpdateEmployeePopupState {
  const factory ProjectUpdateEmployeePopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
