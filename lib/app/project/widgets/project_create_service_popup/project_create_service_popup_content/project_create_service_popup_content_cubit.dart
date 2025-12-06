import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/request_response/create_service/create_service_request.dart';
import 'package:basic/app/project/request_response/create_service/create_service_response.dart';
import 'package:basic/app/project/services/services_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_create_service_popup_content_state.dart';

part 'project_create_service_popup_content_cubit.freezed.dart';

class ProjectCreateServicePopupContentCubit
    extends BaseCubit<ProjectCreateServicePopupContentState> {
  late ServicesService servicesService;
  ProjectCreateServicePopupContentCubit({required super.context}) : super(
      initialState: ProjectCreateServicePopupContentState.initial(
          loadingButton: false)){
    servicesService=GetIt.instance<ServicesService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }


    CreateServiceRequest createRequestData({
      required String name,
      int? price
      }) {
        final request = CreateServiceRequest(
          name: name,
          price: price,
            userId: AuthenticationUtils.loggedUser!.user!.id
        );
        return request;
      }

    Future<CreateServiceResponse> createService(
          CreateServiceRequest request) async {
        return servicesService.createService(request).then((value) {
          emit(state.copyWith(
              createServiceResponse: value,
              createServiceStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(createServiceStatus: BooleanStatus.error));
          throw error;
        });
      }
}
