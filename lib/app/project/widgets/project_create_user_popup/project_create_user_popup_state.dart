part of 'project_create_user_popup_cubit.dart';

@freezed
abstract class ProjectCreateUserPopupState with _$ProjectCreateUserPopupState {
  const factory ProjectCreateUserPopupState.initial({
  BooleanStatus? popupStatus
  }) = _Initial;
}
