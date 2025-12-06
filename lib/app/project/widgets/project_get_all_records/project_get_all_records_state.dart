part of 'project_get_all_records_cubit.dart';

@freezed
abstract class ProjectGetAllRecordsState with _$ProjectGetAllRecordsState {
  const factory ProjectGetAllRecordsState.initial({
    GetAllRecordsResponse? getAllRecordsResponse,
    @Default(BooleanStatus.initial) BooleanStatus getAllRecordsStatus,
}) = _Initial;
}
