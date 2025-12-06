import 'package:basic/app/project/request_response/create_user/create_user_request.dart';
import 'package:basic/app/project/request_response/create_user/create_user_response.dart';
import 'package:basic/app/project/services/users_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_create_user_popup_content_state.dart';

part 'project_create_user_popup_content_cubit.freezed.dart';

class ProjectCreateUserPopupContentCubit
    extends BaseCubit<ProjectCreateUserPopupContentState> {
  late UsersService usersService;
  ProjectCreateUserPopupContentCubit({required super.context}) : super(
      initialState: ProjectCreateUserPopupContentState.initial(
          loadingButton: false)){
    usersService=GetIt.instance<UsersService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    CreateUserRequest createRequestData({
      required String name,
      required String email,
      required String password,
      required int role
      }) {
        final request = CreateUserRequest(
          name: name,
          email: email,
          password: password,
          role: role
        );
        return request;
      }

    Future<CreateUserResponse> createUser(
          CreateUserRequest request) async {
        return usersService.createUser(request).then((value) {
          emit(state.copyWith(
              createUserResponse: value,
              createUserStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(createUserStatus: BooleanStatus.error));
          throw error;
        });
      }
}
