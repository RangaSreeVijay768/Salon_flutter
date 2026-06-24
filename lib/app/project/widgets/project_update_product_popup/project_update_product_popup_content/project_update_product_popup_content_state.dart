part of 'project_update_product_popup_content_cubit.dart';

@freezed
abstract class ProjectUpdateProductPopupContentState
    with _$ProjectUpdateProductPopupContentState {
  const factory ProjectUpdateProductPopupContentState.initial({
    bool? loadingButton,
    UpdateProductResponse? updateProductResponse,
    @Default(BooleanStatus.initial) BooleanStatus updateProductStatus,
    String? productName,
    double? price,
    double? quantity,
    String? description
  }) = _Initial;
}
