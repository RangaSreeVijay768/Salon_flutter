part of 'project_update_user_popup_content_cubit.dart';

@freezed
abstract class ProjectUpdateUserPopupContentState
    with _$ProjectUpdateUserPopupContentState {
  const factory ProjectUpdateUserPopupContentState.initial({
    bool? loadingButton,
    UpdateUserResponse? updateUserResponse,
    @Default(BooleanStatus.initial) BooleanStatus updateUserStatus,
    String? userName,
    String? userEmail,
    String? userPassword,
    int? userRole
  }) = _Initial;
}
