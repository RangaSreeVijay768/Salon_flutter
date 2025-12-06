part of 'projects_employees_screen_cubit.dart';

@freezed
abstract class ProjectsEmployeesScreenState
    with _$ProjectsEmployeesScreenState {
  const factory ProjectsEmployeesScreenState.initial({
    ProjectGetAllEmployeesState? projectGetAllEmployeesState,
    String? searchText
}) = _Initial;
}
