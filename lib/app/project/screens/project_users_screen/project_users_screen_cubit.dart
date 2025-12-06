import 'package:basic/app/project/widgets/project_get_all_users/project_get_all_users_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_users_screen_state.dart';

part 'project_users_screen_cubit.freezed.dart';

class ProjectUsersScreenCubit extends BaseCubit<ProjectUsersScreenState> {
  ProjectUsersScreenCubit({required super.context})
      : super(initialState: ProjectUsersScreenState.initial());
}