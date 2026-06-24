part of 'project_create_record_popup_content_cubit.dart';

@freezed
abstract class ProjectCreateRecordPopupContentState
    with _$ProjectCreateRecordPopupContentState {
  const factory ProjectCreateRecordPopupContentState.initial({
    bool? loadingButton,
    CreateRecordResponse? createRecordResponse,
    @Default(BooleanStatus.initial) BooleanStatus createRecordStatus,
    @Default("Cash") String selectedPayment,
    DateTime? selectedDate,
    double? amount,
    ProjectGetAllCustomersState? projectGetAllCustomersState,
    ProjectGetAllServicesState? projectGetAllServicesState,
    ProjectGetAllEmployeesState? projectGetAllEmployeesState,
    ProjectCustomersDropdownState? projectCustomersDropdownState,
    ProjectServicesDropdownState? projectServicesDropdownState,
    ProjectEmployeesDropdownState? projectEmployeesDropdownState,
    ProjectProductsDropdownState? projectProductsDropdownState,
    @Default({}) Map<String, int>? productQty,
  }) = _Initial;
}
