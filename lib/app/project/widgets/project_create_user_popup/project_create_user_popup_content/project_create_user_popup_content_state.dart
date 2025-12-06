part of 'project_create_user_popup_content_cubit.dart';

@freezed
abstract class ProjectCreateUserPopupContentState
    with _$ProjectCreateUserPopupContentState {
  const factory ProjectCreateUserPopupContentState.initial({
    bool? loadingButton,
    CreateUserResponse? createUserResponse,
    @Default(BooleanStatus.initial) BooleanStatus createUserStatus,
    String? userName,
    String? userEmail,
    String? userPassword,
    int? userRole
  }) = _Initial;
}
