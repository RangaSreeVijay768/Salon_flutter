import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/request_response/create_record/create_record_request.dart';
import 'package:basic/app/project/request_response/create_record/create_record_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:basic/app/project/widgets/project_customers_dropdown/project_customers_dropdown.dart';
import 'package:basic/app/project/widgets/project_customers_dropdown/project_customers_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_employees_dropdown/project_employees_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services_cubit.dart';
import 'package:basic/app/project/widgets/project_products_dropdown/project_products_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_services_dropdown/project_services_dropdown.dart';
import 'package:basic/app/project/widgets/project_services_dropdown/project_services_dropdown_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_create_record_popup_content_state.dart';

part 'project_create_record_popup_content_cubit.freezed.dart';

class ProjectCreateRecordPopupContentCubit
    extends BaseCubit<ProjectCreateRecordPopupContentState> {
  late RecordsService recordsService;
  ProjectCreateRecordPopupContentCubit({required super.context}) : super(
      initialState: ProjectCreateRecordPopupContentState.initial(
          loadingButton: false, selectedDate: DateTime.now())){
    recordsService=GetIt.instance<RecordsService>();
  }

  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    CreateRecordRequest createRequestData({
      required String customerId,
      required List<String?> serviceId,
      required List<String?> employeeId,
      required DateTime date,
      required double amount,
      required String paymentStatus,
      required String paymentType,
      required List<ProductList> productList
      }) {
        final request = CreateRecordRequest(
          customerId: customerId,
          serviceId: serviceId,
          employeeId: employeeId,
          date: date,
          amount: amount,
          paymentStatus: paymentStatus,
          paymentType: paymentType,
          userId: AuthenticationUtils.loggedUser!.user!.id,
          productList: productList
        );
        return request;
      }

    Future<CreateRecordResponse> createRecord(
          CreateRecordRequest request) async {
        return recordsService.createRecord(request).then((value) {
          emit(state.copyWith(
              createRecordResponse: value,
              createRecordStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(createRecordStatus: BooleanStatus.error));
          throw error;
        });
      }
}
