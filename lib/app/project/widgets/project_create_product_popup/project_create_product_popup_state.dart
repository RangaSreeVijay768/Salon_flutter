part of 'project_create_product_popup_cubit.dart';

@freezed
abstract class ProjectCreateProductPopupState with _$ProjectCreateProductPopupState {
  const factory ProjectCreateProductPopupState.initial({
  BooleanStatus? popupStatus,
  }) = _Initial;
}
