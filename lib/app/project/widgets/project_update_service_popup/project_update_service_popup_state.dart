part of 'project_update_service_popup_cubit.dart';

@freezed
abstract class ProjectUpdateServicePopupState
    with _$ProjectUpdateServicePopupState {
  const factory ProjectUpdateServicePopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
