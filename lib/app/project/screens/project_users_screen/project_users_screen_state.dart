part of 'project_users_screen_cubit.dart';

@freezed
abstract class ProjectUsersScreenState with _$ProjectUsersScreenState {
  const factory ProjectUsersScreenState.initial({
    ProjectGetAllUsersState? projectGetAllUsersState,
    String? userSearchText
}) = _Initial;
}
