part of 'project_customers_screen_cubit.dart';

@freezed
abstract class ProjectCustomersScreenState with _$ProjectCustomersScreenState {
  const factory ProjectCustomersScreenState.initial({
    ProjectGetAllCustomersState? projectGetAllCustomersState,
    String? searchText
}) = _Initial;
}
