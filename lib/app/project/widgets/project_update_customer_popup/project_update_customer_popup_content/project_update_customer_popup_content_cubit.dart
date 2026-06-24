import 'package:basic/app/project/request_response/update_customer/update_customer_request.dart';
import 'package:basic/app/project/request_response/update_customer/update_customer_response.dart';
import 'package:basic/app/project/services/customers_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_update_customer_popup_content_state.dart';

part 'project_update_customer_popup_content_cubit.freezed.dart';

class ProjectUpdateCustomerPopupContentCubit
    extends BaseCubit<ProjectUpdateCustomerPopupContentState> {
  late CustomersService customersService;
  ProjectUpdateCustomerPopupContentCubit({required super.context}) : super(
      initialState: ProjectUpdateCustomerPopupContentState.initial(
          loadingButton: false)){
    customersService=GetIt.instance<CustomersService>();
  }

  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    UpdateCustomerRequest createRequestData({
      required String customerId,
      required String name,
      required String contact,
      DateTime? birthDate,
      DateTime? anniversaryDate
      }) {
        final request = UpdateCustomerRequest(
          id: customerId,
          name: name,
          contact: contact,
          birthDate: birthDate,
          anniversaryDate: anniversaryDate
        );
        return request;
      }

    Future<UpdateCustomerResponse> updateCustomer(
          UpdateCustomerRequest request) async {
        return customersService.updateCustomer(request).then((value) {
          emit(state.copyWith(
              updateCustomerResponse: value,
              updateCustomerStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(updateCustomerStatus: BooleanStatus.error));
          throw error;
        });
      }
}
