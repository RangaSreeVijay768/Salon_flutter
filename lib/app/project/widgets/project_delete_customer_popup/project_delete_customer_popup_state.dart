part of 'project_delete_customer_popup_cubit.dart';

@freezed
abstract class ProjectDeleteCustomerPopupState
    with _$ProjectDeleteCustomerPopupState {
  const factory ProjectDeleteCustomerPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
