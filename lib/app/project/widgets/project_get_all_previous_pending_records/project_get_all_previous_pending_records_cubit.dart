import 'package:basic/app/project/request_response/get_all_previous_pending_records/get_all_previous_pending_records_request.dart';
import 'package:basic/app/project/request_response/get_all_previous_pending_records/get_all_previous_pending_records_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_previous_pending_records_state.dart';

part 'project_get_all_previous_pending_records_cubit.freezed.dart';

class ProjectGetAllPreviousPendingRecordsCubit
    extends BaseCubit<ProjectGetAllPreviousPendingRecordsState> {
  late RecordsService recordsService;
  ProjectGetAllPreviousPendingRecordsCubit({required super.context})
      : super(initialState: ProjectGetAllPreviousPendingRecordsState.initial()){
    recordsService=GetIt.instance<RecordsService>();
    getAllPreviousPendingRecords(createRequestData());
  }

    GetAllPreviousPendingRecordsRequest createRequestData() {
        final request = GetAllPreviousPendingRecordsRequest();
        return request;
      }

    Future<GetAllPreviousPendingRecordsResponse> getAllPreviousPendingRecords(
          GetAllPreviousPendingRecordsRequest request) async {
        return recordsService.getAllPreviousPendingRecords(request).then((value) {
          emit(state.copyWith(
              getAllPreviousPendingRecordsResponse: value,
              getAllPreviousPendingRecordsStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getAllPreviousPendingRecordsStatus: BooleanStatus.error));
          throw error;
        });
      }
}