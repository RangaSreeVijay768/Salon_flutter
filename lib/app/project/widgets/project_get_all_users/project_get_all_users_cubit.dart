import 'package:basic/app/project/request_response/get_all_users/get_all_users_request.dart';
import 'package:basic/app/project/request_response/get_all_users/get_all_users_response.dart';
import 'package:basic/app/project/services/users_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_users_state.dart';

part 'project_get_all_users_cubit.freezed.dart';

class ProjectGetAllUsersCubit extends BaseCubit<ProjectGetAllUsersState> {
  late UsersService usersService;
  ProjectGetAllUsersCubit({required super.context})
      : super(initialState: ProjectGetAllUsersState.initial()){
    usersService=GetIt.instance<UsersService>();
    getAllUsers(createRequestData());
  }

    GetAllUsersRequest createRequestData() {
        final request = GetAllUsersRequest();
        return request;
      }

    Future<GetAllUsersResponse> getAllUsers(
          GetAllUsersRequest request) async {
        return usersService.getAllUsers(request).then((value) {
          emit(state.copyWith(
              getAllUsersResponse: value,
              getAllUsersStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getAllUsersStatus: BooleanStatus.error));
          throw error;
        });
      }
}