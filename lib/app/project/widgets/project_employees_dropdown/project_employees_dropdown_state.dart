part of 'project_employees_dropdown_cubit.dart';

@freezed
abstract class ProjectEmployeesDropdownState
    with _$ProjectEmployeesDropdownState {
  const factory ProjectEmployeesDropdownState.initial({
    String? employeeId,
    List<String?>? employeeIds
}) = _Initial;
}
