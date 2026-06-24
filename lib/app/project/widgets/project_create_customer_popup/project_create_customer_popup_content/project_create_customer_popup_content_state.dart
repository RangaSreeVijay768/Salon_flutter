part of 'project_create_customer_popup_content_cubit.dart';

@freezed
abstract class ProjectCreateCustomerPopupContentState
    with _$ProjectCreateCustomerPopupContentState {
  const factory ProjectCreateCustomerPopupContentState.initial({
    bool? loadingButton,
    String? customerName,
    String? mobileNumber,
    DateTime? birthDate,
    DateTime? anniversaryDate,
    CreateCustomerResponse? createCustomerResponse,
    @Default(BooleanStatus.initial) BooleanStatus createCustomerStatus,
  }) = _Initial;
}
