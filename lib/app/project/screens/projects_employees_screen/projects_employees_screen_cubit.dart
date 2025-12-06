import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'projects_employees_screen_state.dart';

part 'projects_employees_screen_cubit.freezed.dart';

class ProjectsEmployeesScreenCubit
    extends BaseCubit<ProjectsEmployeesScreenState> {
  ProjectsEmployeesScreenCubit({required super.context})
      : super(initialState: ProjectsEmployeesScreenState.initial());
}
