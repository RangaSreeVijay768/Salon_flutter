part of 'project_get_all_users_cubit.dart';

@freezed
abstract class ProjectGetAllUsersState with _$ProjectGetAllUsersState {
  const factory ProjectGetAllUsersState.initial({
    GetAllUsersResponse? getAllUsersResponse,
    @Default(BooleanStatus.initial) BooleanStatus getAllUsersStatus,
}) = _Initial;
}
