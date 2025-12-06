import 'package:basic/app/core/network/dio_client.dart';
import 'package:basic/app/core/api_url/api_url.dart';
import 'package:basic/app/project/request_response/create_customer/create_customer_request.dart';
import 'package:basic/app/project/request_response/create_customer/create_customer_response.dart';
import 'package:basic/app/project/request_response/delete_customer/delete_customer_request.dart';
import 'package:basic/app/project/request_response/delete_customer/delete_customer_response.dart';
import 'package:basic/app/project/request_response/get_all_customers/get_all_customers_request.dart';
import 'package:basic/app/project/request_response/get_all_customers/get_all_customers_response.dart';
import 'package:basic/app/project/request_response/update_customer/update_customer_request.dart';
import 'package:basic/app/project/request_response/update_customer/update_customer_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/error_logger.dart';


part 'customers_repo.g.dart';


@RestApi()
abstract class CustomersRestClient {
  factory CustomersRestClient(Dio dio, {String baseUrl}) = _CustomersRestClient;

  @GET("/customers/getAll")
  Future<GetAllCustomersResponse> getAllCustomers(@Body() GetAllCustomersRequest getAllCustomersRequest);

  @POST("/customers/create")
  Future<CreateCustomerResponse> createCustomer(@Body() CreateCustomerRequest createCustomerRequest);

  @PUT("/customers/update/{id}")
  Future<UpdateCustomerResponse> updateCustomer(@Body() UpdateCustomerRequest updateCustomerRequest, @Path("id") String id);

  @DELETE("/customers/delete/{id}")
  Future<DeleteCustomerResponse> deleteCustomer(@Body() DeleteCustomerRequest deleteCustomerRequest, @Path("id") String id);

}


@singleton
class CustomersRepo extends RestService {
  late CustomersRestClient customersRestClient;

  CustomersRepo() : super() {
    this.customersRestClient =
        CustomersRestClient(getDioClient(), baseUrl: ApiUrl.url);
  }

  Future<GetAllCustomersResponse> getAllCustomers(GetAllCustomersRequest request) {
    return customersRestClient.getAllCustomers(request);
  }

  Future<CreateCustomerResponse> createCustomer(CreateCustomerRequest request) {
    return customersRestClient.createCustomer(request);
  }

  Future<UpdateCustomerResponse> updateCustomer(UpdateCustomerRequest request) {
    return customersRestClient.updateCustomer(request, request.id!);
  }

  Future<DeleteCustomerResponse> deleteCustomer(DeleteCustomerRequest request) {
    return customersRestClient.deleteCustomer(request, request.id!);
  }

}
