part of 'project_dashboard_screen_cubit.dart';

@freezed
abstract class ProjectDashboardScreenState with _$ProjectDashboardScreenState {
  const factory ProjectDashboardScreenState.initial({
    ProjectGetAllAnalyticsState? projectGetAllAnalyticsState
}) = _Initial;
}
