import 'package:basic/app/core/network/dio_client.dart';
import 'package:basic/app/core/api_url/api_url.dart';
import 'package:basic/app/project/request_response/create_service/create_service_request.dart';
import 'package:basic/app/project/request_response/create_service/create_service_response.dart';
import 'package:basic/app/project/request_response/delete_service/delete_service_request.dart';
import 'package:basic/app/project/request_response/delete_service/delete_service_response.dart';
import 'package:basic/app/project/request_response/get_all_services/get_all_services_request.dart';
import 'package:basic/app/project/request_response/get_all_services/get_all_services_response.dart';
import 'package:basic/app/project/request_response/update_service/update_service_request.dart';
import 'package:basic/app/project/request_response/update_service/update_service_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/error_logger.dart';


part 'services_repo.g.dart';


@RestApi()
abstract class ServicesRestClient {
  factory ServicesRestClient(Dio dio, {String baseUrl}) = _ServicesRestClient;

  @GET("/services/getAll")
  Future<GetAllServicesResponse> getAllServices(@Body() GetAllServicesRequest request);

  @POST("/services/create")
  Future<CreateServiceResponse> createService(@Body() CreateServiceRequest request);

  @PUT("/services/update/{id}")
  Future<UpdateServiceResponse> updateService(@Body() UpdateServiceRequest request, @Path("id") String id);

  @DELETE("/services/delete/{id}")
  Future<DeleteServiceResponse> deleteService(@Body() DeleteServiceRequest request, @Path("id") String id);

}


@singleton
class ServicesRepo extends RestService {
  late ServicesRestClient servicesRestClient;

  ServicesRepo() : super() {
    this.servicesRestClient =
        ServicesRestClient(getDioClient(), baseUrl: ApiUrl.url);
  }

  Future<GetAllServicesResponse> getAllServices(GetAllServicesRequest request) {
    return servicesRestClient.getAllServices(request);
  }

  Future<CreateServiceResponse> createService(CreateServiceRequest request) {
    return servicesRestClient.createService(request);
  }

  Future<UpdateServiceResponse> updateService(UpdateServiceRequest request) {
    return servicesRestClient.updateService(request, request.id!);
  }

  Future<DeleteServiceResponse> deleteService(DeleteServiceRequest request) {
    return servicesRestClient.deleteService(request, request.id!);
  }

}
