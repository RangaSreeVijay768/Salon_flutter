part of 'project_update_employee_popup_content_cubit.dart';

@freezed
abstract class ProjectUpdateEmployeePopupContentState
    with _$ProjectUpdateEmployeePopupContentState {
  const factory ProjectUpdateEmployeePopupContentState.initial({
    bool? loadingButton,
    String? customRoleName,
    String? selectedRole,
    String? employeeName,
    UpdateEmployeeResponse? updateEmployeeResponse,
    @Default(BooleanStatus.initial) BooleanStatus updateEmployeeStatus,
  }) = _Initial;
}
