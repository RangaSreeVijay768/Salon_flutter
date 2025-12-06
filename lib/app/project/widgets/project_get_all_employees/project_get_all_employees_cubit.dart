import 'package:basic/app/project/request_response/get_all_employees/get_all_employees_request.dart';
import 'package:basic/app/project/request_response/get_all_employees/get_all_employees_response.dart';
import 'package:basic/app/project/services/employees_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_employees_state.dart';

part 'project_get_all_employees_cubit.freezed.dart';

class ProjectGetAllEmployeesCubit
    extends BaseCubit<ProjectGetAllEmployeesState> {
  late EmployeesService employeesService;
  ProjectGetAllEmployeesCubit({required super.context})
      : super(initialState: ProjectGetAllEmployeesState.initial()){
    employeesService=GetIt.instance<EmployeesService>();
    getAllEmployees(createRequestData());
  }

    GetAllEmployeesRequest createRequestData() {
        final request = GetAllEmployeesRequest();
        return request;
      }

    Future<GetAllEmployeesResponse> getAllEmployees(
          GetAllEmployeesRequest request) async {
        return employeesService.getAllEmployees(request).then((value) {
          emit(state.copyWith(
              getAllEmployeesResponse: value,
              getAllEmployeesStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getAllEmployeesStatus: BooleanStatus.error));
          throw error;
        });
      }
}