part of 'project_update_record_popup_content_cubit.dart';

@freezed
abstract class ProjectUpdateRecordPopupContentState
    with _$ProjectUpdateRecordPopupContentState {
  const factory ProjectUpdateRecordPopupContentState.initial({
    bool? loadingButton,
    UpdateRecordResponse? updateRecordResponse,
    @Default(BooleanStatus.initial) BooleanStatus updateRecordStatus,
    String? selectedPayment,
    DateTime? selectedDate,
    double? amount,
    ProjectCustomersDropdownState? projectCustomersDropdownState,
    ProjectServicesDropdownState? projectServicesDropdownState,
    ProjectEmployeesDropdownState? projectEmployeesDropdownState,
    ProjectProductsDropdownState? projectProductsDropdownState,
    @Default({}) Map<String, int>? productQty,
  }) = _Initial;
}
