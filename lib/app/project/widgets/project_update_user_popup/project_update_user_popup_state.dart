part of 'project_update_user_popup_cubit.dart';

@freezed
abstract class ProjectUpdateUserPopupState with _$ProjectUpdateUserPopupState {
  const factory ProjectUpdateUserPopupState.initial({
  BooleanStatus? popupStatus
  }) = _Initial;
}
