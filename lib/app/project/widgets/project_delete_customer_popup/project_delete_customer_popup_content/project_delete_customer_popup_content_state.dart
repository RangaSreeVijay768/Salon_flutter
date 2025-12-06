part of 'project_delete_customer_popup_content_cubit.dart';

@freezed
abstract class ProjectDeleteCustomerPopupContentState
    with _$ProjectDeleteCustomerPopupContentState {
  const factory ProjectDeleteCustomerPopupContentState.initial({
    bool? loadingButton,
    DeleteCustomerResponse? deleteCustomerResponse,
    @Default(BooleanStatus.initial) BooleanStatus deleteCustomerStatus,
  }) = _Initial;
}
