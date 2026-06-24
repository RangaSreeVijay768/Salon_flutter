part of 'project_delete_product_popup_content_cubit.dart';

@freezed
abstract class ProjectDeleteProductPopupContentState
    with _$ProjectDeleteProductPopupContentState {
  const factory ProjectDeleteProductPopupContentState.initial({
    bool? loadingButton,
    DeleteProductResponse? deleteProductResponse,
    @Default(BooleanStatus.initial) BooleanStatus deleteProductStatus,
  }) = _Initial;
}
