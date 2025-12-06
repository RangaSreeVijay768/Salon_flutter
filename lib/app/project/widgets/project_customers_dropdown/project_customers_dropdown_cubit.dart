import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_customers_dropdown_state.dart';

part 'project_customers_dropdown_cubit.freezed.dart';

class ProjectCustomersDropdownCubit
    extends BaseCubit<ProjectCustomersDropdownState> {
  ProjectCustomersDropdownCubit({required super.context})
      : super(initialState: ProjectCustomersDropdownState.initial());
}