part of 'project_products_screen_cubit.dart';

@freezed
abstract class ProjectProductsScreenState with _$ProjectProductsScreenState {
  const factory ProjectProductsScreenState.initial({
    ProjectGetAllProductsState? projectGetAllProductsState,
    String? searchText
}) = _Initial;
}
