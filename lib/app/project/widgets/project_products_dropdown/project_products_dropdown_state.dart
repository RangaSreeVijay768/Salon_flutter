part of 'project_products_dropdown_cubit.dart';

@freezed
abstract class ProjectProductsDropdownState
    with _$ProjectProductsDropdownState {
  const factory ProjectProductsDropdownState.initial({
    String? productId,
    List<String?>? productIds
  }) = _Initial;
}
