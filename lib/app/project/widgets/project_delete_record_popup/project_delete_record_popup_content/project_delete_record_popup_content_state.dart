part of 'project_delete_record_popup_content_cubit.dart';

@freezed
abstract class ProjectDeleteRecordPopupContentState
    with _$ProjectDeleteRecordPopupContentState {
  const factory ProjectDeleteRecordPopupContentState.initial({
    bool? loadingButton,
    DeleteRecordResponse? deleteRecordResponse,
    @Default(BooleanStatus.initial) BooleanStatus deleteRecordStatus,
  }) = _Initial;
}
