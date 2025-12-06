part of 'project_get_all_employees_cubit.dart';

@freezed
abstract class ProjectGetAllEmployeesState with _$ProjectGetAllEmployeesState {
  const factory ProjectGetAllEmployeesState.initial({
    GetAllEmployeesResponse? getAllEmployeesResponse,
    @Default(BooleanStatus.initial) BooleanStatus getAllEmployeesStatus,
}) = _Initial;
}
