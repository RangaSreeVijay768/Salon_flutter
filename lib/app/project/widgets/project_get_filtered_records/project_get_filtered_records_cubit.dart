import 'package:basic/app/project/request_response/get_filtered_records/get_filtered_records_request.dart';
import 'package:basic/app/project/request_response/get_filtered_records/get_filtered_records_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_filtered_records_state.dart';

part 'project_get_filtered_records_cubit.freezed.dart';

class ProjectGetFilteredRecordsCubit
    extends BaseCubit<ProjectGetFilteredRecordsState> {
  late RecordsService recordsService;
  ProjectGetFilteredRecordsCubit({required super.context})
      : super(initialState: ProjectGetFilteredRecordsState.initial()){
    recordsService=GetIt.instance<RecordsService>();
    fetchFilteredRecords();
    // getFilteredRecords(createRequestData(startDate: DateTime.now(), endDate: DateTime.now()));
  }

  Future<void> fetchFilteredRecords() async {
    try {
      final filterData = await loadFilterPreferences();

      final request = createRequestData(
        startDate: filterData['startDate'],
        endDate: filterData['endDate'],
        paymentType: filterData['paymentType'],
        serviceId: filterData['serviceId'],
        employeeId: filterData['employeeId'],
        customerId: filterData['customerId'],
        userId: filterData['userId']
      );

      await getFilteredRecords(request);
    } catch (e) {
      emit(state.copyWith(getFilteredRecordsStatus: BooleanStatus.error));
    }
  }


  Future<Map<String, dynamic>> loadFilterPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    final customerId = prefs.getString('filter_customerId');
    final serviceId = prefs.getString('filter_serviceId');
    final employeeId = prefs.getString('filter_employeeId');
    final paymentType = prefs.getString('filter_paymentType');
    final userId = prefs.getString('filter_userId');

    DateTime? startDate;
    final startDateStr = prefs.getString('filter_startDate');
    if (startDateStr?.isNotEmpty == true) {
      try {
        startDate = DateTime.parse(startDateStr!);
      } catch (_) {
        startDate = DateTime.now();
      }
    } else {
      startDate = DateTime.now();
    }

    // Parse end date
    DateTime? endDate;
    final endDateStr = prefs.getString('filter_endDate');
    if (endDateStr?.isNotEmpty == true) {
      try {
        endDate = DateTime.parse(endDateStr!);
      } catch (_) {
        endDate = DateTime.now();
      }
    } else {
      endDate = DateTime.now();
    }
    return {
      'startDate': startDate,
      'endDate': endDate,
      'customerId': customerId,
      'serviceId': serviceId,
      'employeeId': employeeId,
      'paymentType': paymentType,
      'userId': userId
    };
  }

    GetFilteredRecordsRequest createRequestData({
      required DateTime startDate,
      required DateTime endDate,
      String? paymentType,
      String? serviceId,
      String? employeeId,
      String? customerId,
      String? userId
      }) {
      final startDateParam = DateTime(startDate!.year, startDate.month, startDate.day).toIso8601String().split('T')[0];
      final endDateParam = DateTime(endDate!.year, endDate.month, endDate.day).toIso8601String().split('T')[0];
      final request = GetFilteredRecordsRequest(
          startDate: startDateParam,
          endDate: endDateParam,
          paymentType: paymentType,
          serviceId: serviceId,
          employeeId: employeeId,
          customerId: customerId,
        userId: userId
        );
        return request;
      }

    Future<GetFilteredRecordsResponse> getFilteredRecords(
          GetFilteredRecordsRequest request) async {
        return recordsService.getFilteredRecords(request).then((value) {
          emit(state.copyWith(
              getFilteredRecordsResponse: value,
              getFilteredRecordsStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getFilteredRecordsStatus: BooleanStatus.error));
          throw error;
        });
      }
}