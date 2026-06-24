import 'package:basic/app/project/request_response/create_record/create_record_request.dart';
import 'package:basic/app/project/request_response/create_record/create_record_response.dart';
import 'package:basic/app/project/request_response/delete_record/delete_record_request.dart';
import 'package:basic/app/project/request_response/delete_record/delete_record_response.dart';
import 'package:basic/app/project/request_response/get_all_analytics/get_all_analytics_request.dart';
import 'package:basic/app/project/request_response/get_all_analytics/get_all_analytics_response.dart';
import 'package:basic/app/project/request_response/get_all_previous_pending_records/get_all_previous_pending_records_request.dart';
import 'package:basic/app/project/request_response/get_all_previous_pending_records/get_all_previous_pending_records_response.dart';
import 'package:basic/app/project/request_response/get_all_records/get_all_records_request.dart';
import 'package:basic/app/project/request_response/get_all_records/get_all_records_response.dart';
import 'package:basic/app/project/request_response/get_filtered_records/get_filtered_records_request.dart';
import 'package:basic/app/project/request_response/get_filtered_records/get_filtered_records_response.dart';
import 'package:basic/app/project/request_response/get_records_by_date/get_records_by_date_request.dart';
import 'package:basic/app/project/request_response/get_records_by_date/get_records_by_date_response.dart';
import 'package:basic/app/project/request_response/update_record/update_record_request.dart';
import 'package:basic/app/project/request_response/update_record/update_record_response.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../repos/records_repo.dart';

@singleton
class RecordsService {
  late RecordsRepo recordsRepo;

  RecordsService() {
    recordsRepo = GetIt.instance<RecordsRepo>();
  }

  Future<GetAllRecordsResponse> getAllRecords(GetAllRecordsRequest request) {
    return recordsRepo.getAllRecords(request);
  }

  Future<GetRecordsByDateResponse> getRecordsByDate(GetRecordsByDateRequest request) {
    return recordsRepo.getRecordsByDate(request);
  }

  Future<GetFilteredRecordsResponse> getFilteredRecords(GetFilteredRecordsRequest request) {
    return recordsRepo.getFilteredRecords(request);
  }

  Future<GetAllPreviousPendingRecordsResponse> getAllPreviousPendingRecords(GetAllPreviousPendingRecordsRequest request) {
    return recordsRepo.getAllPreviousPendingRecords(request);
  }

  Future<GetAllAnalyticsResponse> getAllAnalytics(GetAllAnalyticsRequest request) {
    return recordsRepo.getAllAnalytics(request);
  }

  Future<CreateRecordResponse> createRecord(CreateRecordRequest request) {
    return recordsRepo.createRecord(request);
  }

  Future<UpdateRecordResponse> updateRecord(UpdateRecordRequest request) {
    return recordsRepo.updateRecord(request);
  }

  Future<DeleteRecordResponse> deleteRecord(DeleteRecordRequest request) {
    return recordsRepo.deleteRecord(request);
  }
}
