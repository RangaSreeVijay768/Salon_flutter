import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/request_response/create_customer/create_customer_request.dart';
import 'package:basic/app/project/request_response/create_customer/create_customer_response.dart';
import 'package:basic/app/project/services/customers_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_create_customer_popup_content_state.dart';

part 'project_create_customer_popup_content_cubit.freezed.dart';

class ProjectCreateCustomerPopupContentCubit
    extends BaseCubit<ProjectCreateCustomerPopupContentState> {
  late CustomersService customersService;
  ProjectCreateCustomerPopupContentCubit({required super.context}) : super(
      initialState: ProjectCreateCustomerPopupContentState.initial(
          loadingButton: false)){
    customersService=GetIt.instance<CustomersService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    CreateCustomerRequest createRequestData({
      required String name,
      String? contact,
      DateTime? birthDate,
      DateTime? anniversaryDate
      }) {
        final request = CreateCustomerRequest(
          name: name,
          contact: contact,
            userId: AuthenticationUtils.loggedUser!.user!.id,
          birthDate: birthDate,
          anniversaryDate: anniversaryDate
        );
        return request;
      }

    Future<CreateCustomerResponse> createCustomer(
          CreateCustomerRequest request) async {
        return customersService.createCustomer(request).then((value) {
          emit(state.copyWith(
              createCustomerResponse: value,
              createCustomerStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(createCustomerStatus: BooleanStatus.error));
          throw error;
        });
      }
}
