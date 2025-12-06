import 'package:basic/app/project/request_response/delete_user/delete_user_request.dart';
import 'package:basic/app/project/request_response/delete_user/delete_user_response.dart';
import 'package:basic/app/project/services/users_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_delete_user_popup_content_state.dart';

part 'project_delete_user_popup_content_cubit.freezed.dart';

class ProjectDeleteUserPopupContentCubit
    extends BaseCubit<ProjectDeleteUserPopupContentState> {
  late UsersService usersService;
  ProjectDeleteUserPopupContentCubit({required super.context}) : super(
      initialState: ProjectDeleteUserPopupContentState.initial(
          loadingButton: false)){
    usersService=GetIt.instance<UsersService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    DeleteUserRequest createRequestData({
      required String id
      }) {
        final request = DeleteUserRequest(
          id: id
        );
        return request;
      }

    Future<DeleteUserResponse> deleteUser(
          DeleteUserRequest request) async {
        return usersService.deleteUser(request).then((value) {
          emit(state.copyWith(
              deleteUserResponse: value,
              deleteUserStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(deleteUserStatus: BooleanStatus.error));
          throw error;
        });
      }
}
