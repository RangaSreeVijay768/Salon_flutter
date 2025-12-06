import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/request_response/create_employee/create_employee_request.dart';
import 'package:basic/app/project/request_response/create_employee/create_employee_response.dart';
import 'package:basic/app/project/services/employees_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_create_employee_popup_content_state.dart';

part 'project_create_employee_popup_content_cubit.freezed.dart';

class ProjectCreateEmployeePopupContentCubit
    extends BaseCubit<ProjectCreateEmployeePopupContentState> {
  late EmployeesService employeesService;
  ProjectCreateEmployeePopupContentCubit({required super.context}) : super(
      initialState: ProjectCreateEmployeePopupContentState.initial(
          loadingButton: false)){
    employeesService=GetIt.instance<EmployeesService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    CreateEmployeeRequest createRequestData({
      required String name,
      required String role
      }) {
        final request = CreateEmployeeRequest(
          name: name,
          role: role,
            userId: AuthenticationUtils.loggedUser!.user!.id
        );
        return request;
      }

    Future<CreateEmployeeResponse> createEmployee(
          CreateEmployeeRequest request) async {
        return employeesService.createEmployee(request).then((value) {
          emit(state.copyWith(
              createEmployeeResponse: value,
              createEmployeeStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(createEmployeeStatus: BooleanStatus.error));
          throw error;
        });
      }
}
