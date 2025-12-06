part of 'project_services_screen_cubit.dart';

@freezed
abstract class ProjectServicesScreenState with _$ProjectServicesScreenState {
  const factory ProjectServicesScreenState.initial({
    ProjectGetAllServicesState? projectGetAllServicesState,
    String? searchText
}) = _Initial;
}
