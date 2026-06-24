part of 'project_delete_product_popup_cubit.dart';

@freezed
abstract class ProjectDeleteProductPopupState
    with _$ProjectDeleteProductPopupState {
  const factory ProjectDeleteProductPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
