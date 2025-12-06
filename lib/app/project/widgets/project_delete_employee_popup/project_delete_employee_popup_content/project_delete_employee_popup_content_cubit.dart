import 'package:basic/app/project/request_response/delete_employee/delete_employee_request.dart';
import 'package:basic/app/project/request_response/delete_employee/delete_employee_response.dart';
import 'package:basic/app/project/services/employees_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_delete_employee_popup_content_state.dart';

part 'project_delete_employee_popup_content_cubit.freezed.dart';

class ProjectDeleteEmployeePopupContentCubit
    extends BaseCubit<ProjectDeleteEmployeePopupContentState> {
  late EmployeesService employeesService;
  ProjectDeleteEmployeePopupContentCubit({required super.context}) : super(
      initialState: ProjectDeleteEmployeePopupContentState.initial(
          loadingButton: false)){
    employeesService=GetIt.instance<EmployeesService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    DeleteEmployeeRequest createRequestData({
      required String employeeId
      }) {
        final request = DeleteEmployeeRequest(id: employeeId);
        return request;
      }

    Future<DeleteEmployeeResponse> deleteEmployee(
          DeleteEmployeeRequest request) async {
        return employeesService.deleteEmployee(request).then((value) {
          emit(state.copyWith(
              deleteEmployeeResponse: value,
              deleteEmployeeStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(deleteEmployeeStatus: BooleanStatus.error));
          throw error;
        });
      }
}
