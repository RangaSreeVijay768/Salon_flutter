part of 'project_get_records_by_date_cubit.dart';

@freezed
abstract class ProjectGetRecordsByDateState
    with _$ProjectGetRecordsByDateState {
  const factory ProjectGetRecordsByDateState.initial({
    GetRecordsByDateResponse? getRecordsByDateResponse,
    @Default(BooleanStatus.initial) BooleanStatus getRecordsByDateStatus,
}) = _Initial;
}
