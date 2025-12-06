part of 'project_analytics_by_month_screen_cubit.dart';

@freezed
abstract class ProjectAnalyticsByMonthScreenState
    with _$ProjectAnalyticsByMonthScreenState {
  const factory ProjectAnalyticsByMonthScreenState.initial({
    ProjectGetAllAnalyticsState? projectGetAllAnalyticsState,
    int? selectedMonth,
    int? selectedYear,
    DateTime? startDate,
    DateTime? endDate
  }) = _Initial;
}
