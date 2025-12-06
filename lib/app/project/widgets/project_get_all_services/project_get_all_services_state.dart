part of 'project_get_all_services_cubit.dart';

@freezed
abstract class ProjectGetAllServicesState with _$ProjectGetAllServicesState {
  const factory ProjectGetAllServicesState.initial({
    GetAllServicesResponse? getAllServicesResponse,
    @Default(BooleanStatus.initial) BooleanStatus getAllServicesStatus,
}) = _Initial;
}
