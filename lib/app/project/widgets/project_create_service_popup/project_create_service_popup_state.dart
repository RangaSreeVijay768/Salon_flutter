part of 'project_create_service_popup_cubit.dart';

@freezed
abstract class ProjectCreateServicePopupState
    with _$ProjectCreateServicePopupState {
  const factory ProjectCreateServicePopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
