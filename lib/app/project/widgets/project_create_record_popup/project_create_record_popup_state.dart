part of 'project_create_record_popup_cubit.dart';

@freezed
abstract class ProjectCreateRecordPopupState
    with _$ProjectCreateRecordPopupState {
  const factory ProjectCreateRecordPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
