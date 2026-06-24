part of 'project_update_product_popup_cubit.dart';

@freezed
abstract class ProjectUpdateProductPopupState
    with _$ProjectUpdateProductPopupState {
  const factory ProjectUpdateProductPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
