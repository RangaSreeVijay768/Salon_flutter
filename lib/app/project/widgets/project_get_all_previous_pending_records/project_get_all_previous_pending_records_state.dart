part of 'project_get_all_previous_pending_records_cubit.dart';

@freezed
abstract class ProjectGetAllPreviousPendingRecordsState
    with _$ProjectGetAllPreviousPendingRecordsState {
  const factory ProjectGetAllPreviousPendingRecordsState.initial({
    GetAllPreviousPendingRecordsResponse? getAllPreviousPendingRecordsResponse,
    @Default(BooleanStatus.initial) BooleanStatus getAllPreviousPendingRecordsStatus,
}) = _Initial;
}
