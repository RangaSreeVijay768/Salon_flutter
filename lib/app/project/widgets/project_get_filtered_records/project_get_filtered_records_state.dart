part of 'project_get_filtered_records_cubit.dart';

@freezed
abstract class ProjectGetFilteredRecordsState
    with _$ProjectGetFilteredRecordsState {
  const factory ProjectGetFilteredRecordsState.initial({
    GetFilteredRecordsResponse? getFilteredRecordsResponse,
    @Default(BooleanStatus.initial) BooleanStatus getFilteredRecordsStatus,
}) = _Initial;
}
