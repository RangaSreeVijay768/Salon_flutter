import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_services_screen_state.dart';

part 'project_services_screen_cubit.freezed.dart';

class ProjectServicesScreenCubit extends BaseCubit<ProjectServicesScreenState> {
  ProjectServicesScreenCubit({required super.context})
      : super(initialState: ProjectServicesScreenState.initial());
}
