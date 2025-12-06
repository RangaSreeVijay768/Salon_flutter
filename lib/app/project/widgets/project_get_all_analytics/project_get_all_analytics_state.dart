part of 'project_get_all_analytics_cubit.dart';

@freezed
abstract class ProjectGetAllAnalyticsState with _$ProjectGetAllAnalyticsState {
  const factory ProjectGetAllAnalyticsState.initial({
    GetAllAnalyticsResponse? getAllAnalyticsResponse,
    @Default(BooleanStatus.initial) BooleanStatus getAllAnalyticsStatus,
}) = _Initial;
}
