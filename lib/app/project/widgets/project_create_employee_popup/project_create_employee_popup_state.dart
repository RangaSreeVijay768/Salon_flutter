part of 'project_create_employee_popup_cubit.dart';

@freezed
abstract class ProjectCreateEmployeePopupState
    with _$ProjectCreateEmployeePopupState {
  const factory ProjectCreateEmployeePopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
