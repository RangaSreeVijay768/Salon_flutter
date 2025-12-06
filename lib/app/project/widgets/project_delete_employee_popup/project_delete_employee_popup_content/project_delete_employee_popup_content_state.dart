part of 'project_delete_employee_popup_content_cubit.dart';

@freezed
abstract class ProjectDeleteEmployeePopupContentState
    with _$ProjectDeleteEmployeePopupContentState {
  const factory ProjectDeleteEmployeePopupContentState.initial({
    bool? loadingButton,
    DeleteEmployeeResponse? deleteEmployeeResponse,
    @Default(BooleanStatus.initial) BooleanStatus deleteEmployeeStatus,
  }) = _Initial;
}
