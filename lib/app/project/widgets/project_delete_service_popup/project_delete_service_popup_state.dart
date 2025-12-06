part of 'project_delete_service_popup_cubit.dart';

@freezed
abstract class ProjectDeleteServicePopupState
    with _$ProjectDeleteServicePopupState {
  const factory ProjectDeleteServicePopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
