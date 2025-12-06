part of 'project_delete_user_popup_content_cubit.dart';

@freezed
abstract class ProjectDeleteUserPopupContentState
    with _$ProjectDeleteUserPopupContentState {
  const factory ProjectDeleteUserPopupContentState.initial({
    bool? loadingButton,
    DeleteUserResponse? deleteUserResponse,
    @Default(BooleanStatus.initial) BooleanStatus deleteUserStatus,
  }) = _Initial;
}
