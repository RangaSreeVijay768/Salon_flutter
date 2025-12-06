import 'package:basic/app/project/request_response/update_employee/update_employee_request.dart';
import 'package:basic/app/project/request_response/update_employee/update_employee_response.dart';
import 'package:basic/app/project/services/employees_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_update_employee_popup_content_state.dart';

part 'project_update_employee_popup_content_cubit.freezed.dart';

class ProjectUpdateEmployeePopupContentCubit
    extends BaseCubit<ProjectUpdateEmployeePopupContentState> {
  late EmployeesService employeesService;
  ProjectUpdateEmployeePopupContentCubit({required super.context}) : super(
      initialState: ProjectUpdateEmployeePopupContentState.initial(
          loadingButton: false)){
    employeesService=GetIt.instance<EmployeesService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    UpdateEmployeeRequest createRequestData({
      required String id,
      required String name,
      required String role
      }) {
        final request = UpdateEmployeeRequest(
          id: id,
          name: name,
          role: role
        );
        return request;
      }

    Future<UpdateEmployeeResponse> updateEmployee(
          UpdateEmployeeRequest request) async {
        return employeesService.updateEmployee(request).then((value) {
          emit(state.copyWith(
              updateEmployeeResponse: value,
              updateEmployeeStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(updateEmployeeStatus: BooleanStatus.error));
          throw error;
        });
      }
}
