import 'package:basic/app/project/request_response/delete_record/delete_record_request.dart';
import 'package:basic/app/project/request_response/delete_record/delete_record_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_delete_record_popup_content_state.dart';

part 'project_delete_record_popup_content_cubit.freezed.dart';

class ProjectDeleteRecordPopupContentCubit
    extends BaseCubit<ProjectDeleteRecordPopupContentState> {
  late RecordsService recordsService;
  ProjectDeleteRecordPopupContentCubit({required super.context}) : super(
      initialState: ProjectDeleteRecordPopupContentState.initial(
          loadingButton: false)){
    recordsService=GetIt.instance<RecordsService>();
  }

  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    DeleteRecordRequest createRequestData({
      required String recordId
      }) {
        final request = DeleteRecordRequest(
          id: recordId
        );
        return request;
      }

    Future<DeleteRecordResponse> deleteRecord(
          DeleteRecordRequest request) async {
        return recordsService.deleteRecord(request).then((value) {
          emit(state.copyWith(
              deleteRecordResponse: value,
              deleteRecordStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(deleteRecordStatus: BooleanStatus.error));
          throw error;
        });
      }
}
