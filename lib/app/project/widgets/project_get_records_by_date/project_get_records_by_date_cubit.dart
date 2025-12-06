import 'package:basic/app/project/request_response/get_records_by_date/get_records_by_date_request.dart';
import 'package:basic/app/project/request_response/get_records_by_date/get_records_by_date_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_records_by_date_state.dart';

part 'project_get_records_by_date_cubit.freezed.dart';

class ProjectGetRecordsByDateCubit
    extends BaseCubit<ProjectGetRecordsByDateState> {
  late RecordsService recordsService;
  ProjectGetRecordsByDateCubit({required super.context, required DateTime dateTime})
      : super(initialState: ProjectGetRecordsByDateState.initial()){
    recordsService=GetIt.instance<RecordsService>();
    getRecordsByDate(createRequestData(dateTime: dateTime));
  }

    GetRecordsByDateRequest createRequestData({
      required DateTime dateTime
      }) {
      final dateOnly = DateTime(dateTime.year, dateTime.month, dateTime.day);
      final dateParam = dateOnly.toIso8601String().split('T')[0]; // "2025-09-26"
      final request = GetRecordsByDateRequest(
          dateTime: dateParam
        );
        return request;
      }

    Future<GetRecordsByDateResponse> getRecordsByDate(
          GetRecordsByDateRequest request) async {
        return recordsService.getRecordsByDate(request).then((value) {
          emit(state.copyWith(
              getRecordsByDateResponse: value,
              getRecordsByDateStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getRecordsByDateStatus: BooleanStatus.error));
          throw error;
        });
      }
}