import 'package:basic/app/project/request_response/update_service/update_service_request.dart';
import 'package:basic/app/project/request_response/update_service/update_service_response.dart';
import 'package:basic/app/project/services/services_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_update_service_popup_content_state.dart';

part 'project_update_service_popup_content_cubit.freezed.dart';

class ProjectUpdateServicePopupContentCubit
    extends BaseCubit<ProjectUpdateServicePopupContentState> {
  late ServicesService servicesService;
  ProjectUpdateServicePopupContentCubit({required super.context}) : super(
      initialState: ProjectUpdateServicePopupContentState.initial(
          loadingButton: false)){
    servicesService=GetIt.instance<ServicesService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    UpdateServiceRequest createRequestData({
      required String serviceId,
      required String name,
      required int price
      }) {
        final request = UpdateServiceRequest(
          id: serviceId,
          name: name,
          price: price
        );
        return request;
      }

    Future<UpdateServiceResponse> updateService(
          UpdateServiceRequest request) async {
        return servicesService.updateService(request).then((value) {
          emit(state.copyWith(
              updateServiceResponse: value,
              updateServiceStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(updateServiceStatus: BooleanStatus.error));
          throw error;
        });
      }
}
