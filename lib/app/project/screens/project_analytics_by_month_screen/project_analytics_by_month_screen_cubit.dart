import 'package:basic/app/project/widgets/project_get_all_analytics/project_get_all_analytics_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_analytics_by_month_screen_state.dart';

part 'project_analytics_by_month_screen_cubit.freezed.dart';

class ProjectAnalyticsByMonthScreenCubit
    extends BaseCubit<ProjectAnalyticsByMonthScreenState> {
  ProjectAnalyticsByMonthScreenCubit({required super.context})
      : super(initialState: ProjectAnalyticsByMonthScreenState.initial(selectedMonth: DateTime.now().month,
      selectedYear: DateTime.now().year,
    startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
    endDate: DateTime(DateTime.now().year, DateTime.now().month + 1, 0),
  ));
}