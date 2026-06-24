part of 'project_create_product_popup_content_cubit.dart';

@freezed
abstract class ProjectCreateProductPopupContentState with _$ProjectCreateProductPopupContentState {
  const factory ProjectCreateProductPopupContentState.initial({
  bool? loadingButton,
    CreateProductResponse? createProductResponse,
    @Default(BooleanStatus.initial) BooleanStatus createProductStatus,
    String? productName,
    double? price,
    double? stock,
    String? description
  }) = _Initial;
}
