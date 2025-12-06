part of 'project_delete_record_popup_cubit.dart';

@freezed
abstract class ProjectDeleteRecordPopupState
    with _$ProjectDeleteRecordPopupState {
  const factory ProjectDeleteRecordPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
