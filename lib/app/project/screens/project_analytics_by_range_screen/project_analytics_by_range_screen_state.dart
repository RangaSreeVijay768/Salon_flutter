part of 'project_analytics_by_range_screen_cubit.dart';

@freezed
abstract class ProjectAnalyticsByRangeScreenState
    with _$ProjectAnalyticsByRangeScreenState {
  const factory ProjectAnalyticsByRangeScreenState.initial({
    ProjectGetAllAnalyticsState? projectGetAllAnalyticsState,
    DateTime? startDate,
    DateTime? endDate
}) = _Initial;
}
