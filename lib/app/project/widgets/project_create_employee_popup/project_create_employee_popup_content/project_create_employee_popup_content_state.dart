part of 'project_create_employee_popup_content_cubit.dart';

@freezed
abstract class ProjectCreateEmployeePopupContentState
    with _$ProjectCreateEmployeePopupContentState {
  const factory ProjectCreateEmployeePopupContentState.initial({
    bool? loadingButton,
    String? selectedRole,
    String? employeeName,
    String? customRoleName,
    CreateEmployeeResponse? createEmployeeResponse,
    @Default(BooleanStatus.initial) BooleanStatus createEmployeeStatus,
  }) = _Initial;
}
