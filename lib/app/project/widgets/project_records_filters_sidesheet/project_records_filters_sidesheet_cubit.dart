import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_records_filters_sidesheet_state.dart';

part 'project_records_filters_sidesheet_cubit.freezed.dart';

class ProjectRecordsFiltersSidesheetCubit
    extends BaseCubit<ProjectRecordsFiltersSidesheetState> {
  ProjectRecordsFiltersSidesheetCubit({required super.context})
      : super(initialState: ProjectRecordsFiltersSidesheetState.initial(startDate: DateTime.now(), endDate: DateTime.now()));
}