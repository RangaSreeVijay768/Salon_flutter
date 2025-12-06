part of 'project_analytics_by_date_screen_cubit.dart';

@freezed
abstract class ProjectAnalyticsByDateScreenState
    with _$ProjectAnalyticsByDateScreenState {
  const factory ProjectAnalyticsByDateScreenState.initial({
    ProjectGetAllAnalyticsState? projectGetAllAnalyticsState,
    DateTime? startDate
}) = _Initial;
}
