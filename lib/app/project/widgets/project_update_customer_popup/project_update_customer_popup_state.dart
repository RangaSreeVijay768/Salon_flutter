part of 'project_update_customer_popup_cubit.dart';

@freezed
abstract class ProjectUpdateCustomerPopupState
    with _$ProjectUpdateCustomerPopupState {
  const factory ProjectUpdateCustomerPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
