import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_services_dropdown_state.dart';

part 'project_services_dropdown_cubit.freezed.dart';

class ProjectServicesDropdownCubit
    extends BaseCubit<ProjectServicesDropdownState> {
  ProjectServicesDropdownCubit({required super.context})
      : super(initialState: ProjectServicesDropdownState.initial());
}