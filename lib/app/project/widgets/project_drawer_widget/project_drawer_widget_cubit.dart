import 'package:basic/app/project/services/users_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_drawer_widget_state.dart';

part 'project_drawer_widget_cubit.freezed.dart';

class ProjectDrawerWidgetCubit extends BaseCubit<ProjectDrawerWidgetState> {
  late UsersService usersService;
  ProjectDrawerWidgetCubit({required super.context})
      : super(initialState: ProjectDrawerWidgetState.initial()){
    usersService=GetIt.instance<UsersService>();
  }

  logout(){
    usersService.deleteUserAuthTokenFromSharedPreferences();
  }
}