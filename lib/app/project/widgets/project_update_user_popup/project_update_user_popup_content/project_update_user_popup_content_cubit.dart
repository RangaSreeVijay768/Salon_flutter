import 'package:basic/app/project/request_response/update_user/update_user_request.dart';
import 'package:basic/app/project/request_response/update_user/update_user_response.dart';
import 'package:basic/app/project/services/users_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_update_user_popup_content_state.dart';

part 'project_update_user_popup_content_cubit.freezed.dart';

class ProjectUpdateUserPopupContentCubit
    extends BaseCubit<ProjectUpdateUserPopupContentState> {
  late UsersService usersService;
  ProjectUpdateUserPopupContentCubit({required super.context}) : super(
      initialState: ProjectUpdateUserPopupContentState.initial(
          loadingButton: false)){
    usersService=GetIt.instance<UsersService>();
  }

  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    UpdateUserRequest createRequestData({
      required String id,
      required String name,
      required String email,
      required String password,
      required int role
      }) {
        final request = UpdateUserRequest(
          id: id,
          name: name,
          email: email,
          password: password,
          role: role
        );
        return request;
      }

    Future<UpdateUserResponse> updateUser(
          UpdateUserRequest request) async {
        return usersService.updateUser(request).then((value) {
          emit(state.copyWith(
              updateUserResponse: value,
              updateUserStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(updateUserStatus: BooleanStatus.error));
          throw error;
        });
      }
}
