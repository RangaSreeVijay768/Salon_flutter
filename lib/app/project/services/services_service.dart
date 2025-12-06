import 'package:basic/app/project/request_response/create_service/create_service_request.dart';
import 'package:basic/app/project/request_response/create_service/create_service_response.dart';
import 'package:basic/app/project/request_response/delete_service/delete_service_request.dart';
import 'package:basic/app/project/request_response/delete_service/delete_service_response.dart';
import 'package:basic/app/project/request_response/get_all_services/get_all_services_request.dart';
import 'package:basic/app/project/request_response/get_all_services/get_all_services_response.dart';
import 'package:basic/app/project/request_response/update_service/update_service_request.dart';
import 'package:basic/app/project/request_response/update_service/update_service_response.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../repos/services_repo.dart';

@singleton
class ServicesService {
  late ServicesRepo servicesRepo;

  ServicesService() {
    servicesRepo = GetIt.instance<ServicesRepo>();
  }

  Future<GetAllServicesResponse> getAllServices(GetAllServicesRequest request) {
    return servicesRepo.getAllServices(request);
  }

  Future<CreateServiceResponse> createService(CreateServiceRequest request) {
    return servicesRepo.createService(request);
  }

  Future<UpdateServiceResponse> updateService(UpdateServiceRequest request) {
    return servicesRepo.updateService(request);
  }

  Future<DeleteServiceResponse> deleteService(DeleteServiceRequest request) {
    return servicesRepo.deleteService(request);
  }
}
