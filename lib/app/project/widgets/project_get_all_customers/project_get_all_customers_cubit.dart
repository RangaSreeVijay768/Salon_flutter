import 'package:basic/app/project/request_response/get_all_customers/get_all_customers_request.dart';
import 'package:basic/app/project/request_response/get_all_customers/get_all_customers_response.dart';
import 'package:basic/app/project/services/customers_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_customers_state.dart';

part 'project_get_all_customers_cubit.freezed.dart';

class ProjectGetAllCustomersCubit
    extends BaseCubit<ProjectGetAllCustomersState> {
  late CustomersService customersService;
  ProjectGetAllCustomersCubit({required super.context})
      : super(initialState: ProjectGetAllCustomersState.initial()){
    customersService=GetIt.instance<CustomersService>();
    getAllCustomers(createRequestData());
  }

    GetAllCustomersRequest createRequestData() {
        final request = GetAllCustomersRequest();
        return request;
      }

    Future<GetAllCustomersResponse> getAllCustomers(
          GetAllCustomersRequest request) async {
        return customersService.getAllCustomers(request).then((value) {
          emit(state.copyWith(
              getAllCustomersResponse: value,
              getAllCustomersStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getAllCustomersStatus: BooleanStatus.error));
          throw error;
        });
      }

}