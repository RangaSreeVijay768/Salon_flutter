import 'package:basic/app/project/request_response/get_all_services/get_all_services_request.dart';
import 'package:basic/app/project/request_response/get_all_services/get_all_services_response.dart';
import 'package:basic/app/project/services/services_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_services_state.dart';

part 'project_get_all_services_cubit.freezed.dart';

class ProjectGetAllServicesCubit extends BaseCubit<ProjectGetAllServicesState> {
  late ServicesService servicesService;
  ProjectGetAllServicesCubit({required super.context})
      : super(initialState: ProjectGetAllServicesState.initial()){
    servicesService=GetIt.instance<ServicesService>();
    getAllServices(createRequestData());
  }

    GetAllServicesRequest createRequestData() {
        final request = GetAllServicesRequest();
        return request;
      }

    Future<GetAllServicesResponse> getAllServices(
          GetAllServicesRequest request) async {
        return servicesService.getAllServices(request).then((value) {
          emit(state.copyWith(
              getAllServicesResponse: value,
              getAllServicesStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(getAllServicesStatus: BooleanStatus.error));
          throw error;
        });
      }
}