part of 'project_get_all_customers_cubit.dart';

@freezed
abstract class ProjectGetAllCustomersState with _$ProjectGetAllCustomersState {
  const factory ProjectGetAllCustomersState.initial({
    GetAllCustomersResponse? getAllCustomersResponse,
    @Default(BooleanStatus.initial) BooleanStatus getAllCustomersStatus,
}) = _Initial;
}
