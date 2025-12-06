import 'package:basic/app/project/widgets/project_get_all_analytics/project_get_all_analytics_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_analytics_by_date_screen_state.dart';

part 'project_analytics_by_date_screen_cubit.freezed.dart';

class ProjectAnalyticsByDateScreenCubit
    extends BaseCubit<ProjectAnalyticsByDateScreenState> {
  ProjectAnalyticsByDateScreenCubit({required super.context})
      : super(initialState: ProjectAnalyticsByDateScreenState.initial(startDate: DateTime.now()));
}