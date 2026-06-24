import 'package:basic/app/core/network/dio_client.dart';
import 'package:basic/app/core/api_url/api_url.dart';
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
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/error_logger.dart';


part 'records_repo.g.dart';


@RestApi()
abstract class RecordsRestClient {
  factory RecordsRestClient(Dio dio, {String baseUrl}) = _RecordsRestClient;

  @GET("/records/getAll")
  Future<GetAllRecordsResponse> getAllRecords(@Body() GetAllRecordsRequest request);

  @GET("/records/getByDate")
  Future<GetRecordsByDateResponse> getRecordsByDate(@Query('date') String dateTime);

  @GET("/records/getFilteredRecords")
  Future<GetFilteredRecordsResponse> getFilteredRecords(@Body() GetFilteredRecordsRequest request);

  @GET("/records/getAllPreviousPendingRecords")
  Future<GetAllPreviousPendingRecordsResponse> getAllPreviousPendingRecords(@Body() GetAllPreviousPendingRecordsRequest request);

  @GET("/analytics/overview")
  Future<GetAllAnalyticsResponse> getAllAnalytics(@Body() GetAllAnalyticsRequest request, @Query('startDate') String startDate, @Query('endDate') String endDate);

  @POST("/records/create")
  Future<CreateRecordResponse> createRecord(@Body() CreateRecordRequest request);

  @PUT("/records/update/{id}")
  Future<UpdateRecordResponse> updateRecord(@Body() UpdateRecordRequest request, @Path("id") String id);

  @DELETE("/records/delete/{id}")
  Future<DeleteRecordResponse> deleteRecord(@Body() DeleteRecordRequest request, @Path("id") String id);

}


@singleton
class RecordsRepo extends RestService {
  late RecordsRestClient recordsRestClient;

  RecordsRepo() : super() {
    this.recordsRestClient =
        RecordsRestClient(getDioClient(), baseUrl: ApiUrl.url);
  }

  Future<GetAllRecordsResponse> getAllRecords(GetAllRecordsRequest request) {
    return recordsRestClient.getAllRecords(request);
  }

  Future<GetRecordsByDateResponse> getRecordsByDate(GetRecordsByDateRequest request) {
    return recordsRestClient.getRecordsByDate(request.dateTime!);
  }

  Future<GetFilteredRecordsResponse> getFilteredRecords(GetFilteredRecordsRequest request) {
    return recordsRestClient.getFilteredRecords(request);
  }

  Future<GetAllPreviousPendingRecordsResponse> getAllPreviousPendingRecords(GetAllPreviousPendingRecordsRequest request) {
    return recordsRestClient.getAllPreviousPendingRecords(request);
  }

  Future<GetAllAnalyticsResponse> getAllAnalytics(GetAllAnalyticsRequest request) {
    return recordsRestClient.getAllAnalytics(request, request.startDate!, request.endDate!);
  }

  Future<CreateRecordResponse> createRecord(CreateRecordRequest request) {
    return recordsRestClient.createRecord(request);
  }

  Future<UpdateRecordResponse> updateRecord(UpdateRecordRequest request) {
    return recordsRestClient.updateRecord(request, request.id!);
  }

  Future<DeleteRecordResponse> deleteRecord(DeleteRecordRequest request) {
    return recordsRestClient.deleteRecord(request, request.id!);
  }


}
