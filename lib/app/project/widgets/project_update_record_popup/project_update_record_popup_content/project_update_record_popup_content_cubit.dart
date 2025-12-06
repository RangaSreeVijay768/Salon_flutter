import 'package:basic/app/project/request_response/update_record/update_record_request.dart';
import 'package:basic/app/project/request_response/update_record/update_record_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:basic/app/project/widgets/project_customers_dropdown/project_customers_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_employees_dropdown/project_employees_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_services_dropdown/project_services_dropdown_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_update_record_popup_content_state.dart';

part 'project_update_record_popup_content_cubit.freezed.dart';

class ProjectUpdateRecordPopupContentCubit
    extends BaseCubit<ProjectUpdateRecordPopupContentState> {
  late RecordsService recordsService;
  ProjectUpdateRecordPopupContentCubit({required super.context, required double amount}) : super(
      initialState: ProjectUpdateRecordPopupContentState.initial(
          loadingButton: false, amount: amount)){
    recordsService=GetIt.instance<RecordsService>();
  }

  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    UpdateRecordRequest createRequestData({
    required String recordId,
      required String customerId,
      required List<String?> serviceId,
      required List<String?> employeeId,
      required DateTime date,
      required double amount,
      required String paymentStatus,
      required String paymentType
    }) {
        final request = UpdateRecordRequest(
          id: recordId,
          customerId: customerId,
          serviceId: serviceId,
          employeeId: employeeId,
          date: date,
          amount: amount,
          paymentStatus: paymentStatus,
          paymentType: paymentType
        );
        return request;
      }

    Future<UpdateRecordResponse> updateRecord(
          UpdateRecordRequest request) async {
        return recordsService.updateRecord(request).then((value) {
          emit(state.copyWith(
              updateRecordResponse: value,
              updateRecordStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(updateRecordStatus: BooleanStatus.error));
          throw error;
        });
      }
}
