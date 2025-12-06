import 'package:basic/app/project/request_response/get_all_records/get_all_records_request.dart';
import 'package:basic/app/project/request_response/get_all_records/get_all_records_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_records_state.dart';

part 'project_get_all_records_cubit.freezed.dart';

class ProjectGetAllRecordsCubit extends BaseCubit<ProjectGetAllRecordsState> {
  late RecordsService recordsService;
  ProjectGetAllRecordsCubit({required super.context})
      : super(initialState: ProjectGetAllRecordsState.initial()){
    recordsService=GetIt.instance<RecordsService>();
    getAllRecords(createRequestData());
  }

    GetAllRecordsRequest createRequestData() {
        final request = GetAllRecordsRequest();
        return request;
      }

    Future<GetAllRecordsResponse> getAllRecords(
          GetAllRecordsRequest request) async {
        return recordsService.getAllRecords(request).then((value) {
          emit(state.copyWith(
              getAllRecordsResponse: value,
              getAllRecordsStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getAllRecordsStatus: BooleanStatus.error));
          throw error;
        });
      }
}