part of 'project_customers_dropdown_cubit.dart';

@freezed
abstract class ProjectCustomersDropdownState
    with _$ProjectCustomersDropdownState {
  const factory ProjectCustomersDropdownState.initial({
    String? customerId,
    List<String?>? customerIds
}) = _Initial;
}
