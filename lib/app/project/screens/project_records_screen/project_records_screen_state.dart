part of 'project_records_screen_cubit.dart';

@freezed
abstract class ProjectRecordsScreenState with _$ProjectRecordsScreenState {
  const factory ProjectRecordsScreenState.initial({
    ProjectGetAllRecordsState? projectGetAllRecordsState,
    ProjectGetAllCustomersState? projectGetAllCustomersState,
    ProjectGetAllServicesState? projectGetAllServicesState,
    ProjectGetAllEmployeesState? projectGetAllEmployeesState,
    ProjectGetFilteredRecordsState? projectGetFilteredRecordsState,
    ProjectRecordsFiltersSidesheetState? projectRecordsFiltersSidesheetState,
    ProjectGetAllUsersState? projectGetAllUsersState,
    ProjectGetAllProductsState? projectGetAllProductsState,
    ProjectGetAllPreviousPendingRecordsState? projectGetAllPreviousPendingRecordsState,
    String? startDate,
    String? endDate,
    String? customerId,
    String? employeeId,
    String? serviceId,
    String? productId,
    String? paymentType,
    String? userId,
    bool? isFetchingRecords,
    String? searchText,
    @Default(false) bool showFilters
  }) = _Initial;
}
