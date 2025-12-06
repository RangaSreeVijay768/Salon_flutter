import 'package:basic/app/project/request_response/delete_service/delete_service_request.dart';
import 'package:basic/app/project/request_response/delete_service/delete_service_response.dart';
import 'package:basic/app/project/services/services_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_delete_service_popup_content_state.dart';

part 'project_delete_service_popup_content_cubit.freezed.dart';

class ProjectDeleteServicePopupContentCubit
    extends BaseCubit<ProjectDeleteServicePopupContentState> {
  late ServicesService servicesService;
  ProjectDeleteServicePopupContentCubit({required super.context}) : super(
      initialState: ProjectDeleteServicePopupContentState.initial(
          loadingButton: false)){
    servicesService=GetIt.instance<ServicesService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    DeleteServiceRequest createRequestData({
      required String serviceId
      }) {
        final request = DeleteServiceRequest(id: serviceId);
        return request;
      }

    Future<DeleteServiceResponse> deleteService(
          DeleteServiceRequest request) async {
        return servicesService.deleteService(request).then((value) {
          emit(state.copyWith(
              deleteServiceResponse: value,
              deleteServiceStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(deleteServiceStatus: BooleanStatus.error));
          throw error;
        });
      }
}
