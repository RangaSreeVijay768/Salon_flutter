import 'package:basic/app/core/network/dio_client.dart';
import 'package:basic/app/core/api_url/api_url.dart';
import 'package:basic/app/project/request_response/create_employee/create_employee_request.dart';
import 'package:basic/app/project/request_response/create_employee/create_employee_response.dart';
import 'package:basic/app/project/request_response/delete_employee/delete_employee_request.dart';
import 'package:basic/app/project/request_response/delete_employee/delete_employee_response.dart';
import 'package:basic/app/project/request_response/get_all_employees/get_all_employees_request.dart';
import 'package:basic/app/project/request_response/get_all_employees/get_all_employees_response.dart';
import 'package:basic/app/project/request_response/update_employee/update_employee_request.dart';
import 'package:basic/app/project/request_response/update_employee/update_employee_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/error_logger.dart';


part 'employees_repo.g.dart';


@RestApi()
abstract class EmployeesRestClient {
  factory EmployeesRestClient(Dio dio, {String baseUrl}) = _EmployeesRestClient;

  @GET("/employees/getAll")
  Future<GetAllEmployeesResponse> getAllEmployees(@Body() GetAllEmployeesRequest request);

  @POST("/employees/create")
  Future<CreateEmployeeResponse> createEmployee(@Body() CreateEmployeeRequest request);

  @PUT("/employees/update/{id}")
  Future<UpdateEmployeeResponse> updateEmployee(@Body() UpdateEmployeeRequest request, @Path("id") String id);

  @DELETE("/employees/delete/{id}")
  Future<DeleteEmployeeResponse> deleteEmployee(@Body() DeleteEmployeeRequest request, @Path("id") String id);


}


@singleton
class EmployeesRepo extends RestService {
  late EmployeesRestClient employeesRestClient;

  EmployeesRepo() : super() {
    this.employeesRestClient =
        EmployeesRestClient(getDioClient(), baseUrl: ApiUrl.url);
  }

  Future<GetAllEmployeesResponse> getAllEmployees(GetAllEmployeesRequest request) {
    return employeesRestClient.getAllEmployees(request);
  }

  Future<CreateEmployeeResponse> createEmployee(CreateEmployeeRequest request) {
    return employeesRestClient.createEmployee(request);
  }

  Future<UpdateEmployeeResponse> updateEmployee(UpdateEmployeeRequest request) {
    return employeesRestClient.updateEmployee(request, request.id!);
  }

  Future<DeleteEmployeeResponse> deleteEmployee(DeleteEmployeeRequest request) {
    return employeesRestClient.deleteEmployee(request, request.id!);
  }


}
