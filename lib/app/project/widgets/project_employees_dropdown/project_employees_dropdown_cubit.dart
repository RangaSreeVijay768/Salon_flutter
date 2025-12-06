import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_employees_dropdown_state.dart';

part 'project_employees_dropdown_cubit.freezed.dart';

class ProjectEmployeesDropdownCubit
    extends BaseCubit<ProjectEmployeesDropdownState> {
  ProjectEmployeesDropdownCubit({required super.context})
      : super(initialState: ProjectEmployeesDropdownState.initial());
}