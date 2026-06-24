part of 'project_update_customer_popup_content_cubit.dart';

@freezed
abstract class ProjectUpdateCustomerPopupContentState
    with _$ProjectUpdateCustomerPopupContentState {
  const factory ProjectUpdateCustomerPopupContentState.initial({
    bool? loadingButton,
    String? customerName,
    String? mobileNumber,
    DateTime? birthDate,
    DateTime? anniversaryDate,
    UpdateCustomerResponse? updateCustomerResponse,
    @Default(BooleanStatus.initial) BooleanStatus updateCustomerStatus,
  }) = _Initial;
}
