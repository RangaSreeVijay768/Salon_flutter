part of 'project_services_dropdown_cubit.dart';

@freezed
abstract class ProjectServicesDropdownState
    with _$ProjectServicesDropdownState {
  const factory ProjectServicesDropdownState.initial({
    String? serviceId,
    List<String?>? serviceIds
}) = _Initial;
}
