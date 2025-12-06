part of 'project_records_filters_sidesheet_cubit.dart';

@freezed
abstract class ProjectRecordsFiltersSidesheetState
    with _$ProjectRecordsFiltersSidesheetState {
  const factory ProjectRecordsFiltersSidesheetState.initial({
    String? paymentType,
    DateTime? selectedDate,
    DateTime? startDate,
    DateTime? endDate,
    String? customerId,
    String? serviceId,
    String? employeeId,
    String? userId
}) = _Initial;
}
