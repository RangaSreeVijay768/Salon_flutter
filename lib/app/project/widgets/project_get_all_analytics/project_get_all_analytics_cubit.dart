import 'package:basic/app/project/request_response/get_all_analytics/get_all_analytics_request.dart';
import 'package:basic/app/project/request_response/get_all_analytics/get_all_analytics_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_analytics_state.dart';

part 'project_get_all_analytics_cubit.freezed.dart';

class ProjectGetAllAnalyticsCubit
    extends BaseCubit<ProjectGetAllAnalyticsState> {
  late RecordsService recordsService;
  ProjectGetAllAnalyticsCubit({required super.context, required DateTime startDate, required DateTime endDate})
      : super(initialState: ProjectGetAllAnalyticsState.initial()){
    recordsService=GetIt.instance<RecordsService>();
    getAllAnalytics(createRequestData(startDate: startDate, endDate: endDate));
  }

    GetAllAnalyticsRequest createRequestData({
    required DateTime startDate,
      required DateTime endDate
      }) {
        final request = GetAllAnalyticsRequest(
          startDate: DateTime(startDate.year, startDate.month, startDate.day).toIso8601String().split('T')[0],
          endDate: DateTime(endDate.year, endDate.month, endDate.day).toIso8601String().split('T')[0]
        );
        return request;
      }

    Future<GetAllAnalyticsResponse> getAllAnalytics(
          GetAllAnalyticsRequest request) async {
        return recordsService.getAllAnalytics(request).then((value) {
          emit(state.copyWith(
              getAllAnalyticsResponse: value,
              getAllAnalyticsStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getAllAnalyticsStatus: BooleanStatus.error));
          throw error;
        });
      }
}