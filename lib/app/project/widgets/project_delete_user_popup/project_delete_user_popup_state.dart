part of 'project_delete_user_popup_cubit.dart';

@freezed
abstract class ProjectDeleteUserPopupState with _$ProjectDeleteUserPopupState {
  const factory ProjectDeleteUserPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
