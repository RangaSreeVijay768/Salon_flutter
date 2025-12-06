part of 'project_delete_employee_popup_cubit.dart';

@freezed
abstract class ProjectDeleteEmployeePopupState
    with _$ProjectDeleteEmployeePopupState {
  const factory ProjectDeleteEmployeePopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
