part of 'project_create_customer_popup_cubit.dart';

@freezed
abstract class ProjectCreateCustomerPopupState
    with _$ProjectCreateCustomerPopupState {
  const factory ProjectCreateCustomerPopupState.initial({
    BooleanStatus? popupStatus
  }) = _Initial;
}
