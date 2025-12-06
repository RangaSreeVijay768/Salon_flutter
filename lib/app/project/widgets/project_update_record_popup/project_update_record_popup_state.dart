part of 'project_update_record_popup_cubit.dart';

@freezed
abstract class ProjectUpdateRecordPopupState
    with _$ProjectUpdateRecordPopupState {
  const factory ProjectUpdateRecordPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
