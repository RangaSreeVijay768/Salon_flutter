import 'package:basic/app/project/request_response/delete_customer/delete_customer_request.dart';
import 'package:basic/app/project/request_response/delete_customer/delete_customer_response.dart';
import 'package:basic/app/project/services/customers_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_delete_customer_popup_content_state.dart';

part 'project_delete_customer_popup_content_cubit.freezed.dart';

class ProjectDeleteCustomerPopupContentCubit
    extends BaseCubit<ProjectDeleteCustomerPopupContentState> {
  late CustomersService customersService;
  ProjectDeleteCustomerPopupContentCubit({required super.context}) : super(
      initialState: ProjectDeleteCustomerPopupContentState.initial(
          loadingButton: false)){
    customersService=GetIt.instance<CustomersService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    DeleteCustomerRequest createRequestData({
      required String id
      }) {
        final request = DeleteCustomerRequest(id: id);
        return request;
      }

    Future<DeleteCustomerResponse> deleteCustomer(
          DeleteCustomerRequest request) async {
        return customersService.deleteCustomer(request).then((value) {
          emit(state.copyWith(
              deleteCustomerResponse: value,
              deleteCustomerStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(deleteCustomerStatus: BooleanStatus.error));
          throw error;
        });
      }
}
