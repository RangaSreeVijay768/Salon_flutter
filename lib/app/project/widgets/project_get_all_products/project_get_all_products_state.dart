part of 'project_get_all_products_cubit.dart';

@freezed
abstract class ProjectGetAllProductsState with _$ProjectGetAllProductsState {
const factory ProjectGetAllProductsState.initial({
  GetAllProductsResponse? getAllProductsResponse,
  @Default(BooleanStatus.initial) BooleanStatus getAllProductsStatus,
}) = _Initial;
}
