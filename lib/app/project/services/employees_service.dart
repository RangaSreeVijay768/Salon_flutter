import 'package:basic/app/project/request_response/create_employee/create_employee_request.dart';
import 'package:basic/app/project/request_response/create_employee/create_employee_response.dart';
import 'package:basic/app/project/request_response/delete_employee/delete_employee_request.dart';
import 'package:basic/app/project/request_response/delete_employee/delete_employee_response.dart';
import 'package:basic/app/project/request_response/get_all_employees/get_all_employees_request.dart';
import 'package:basic/app/project/request_response/get_all_employees/get_all_employees_response.dart';
import 'package:basic/app/project/request_response/update_employee/update_employee_request.dart';
import 'package:basic/app/project/request_response/update_employee/update_employee_response.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../repos/employees_repo.dart';

@singleton
class EmployeesService {
  late EmployeesRepo employeesRepo;

  EmployeesService() {
    employeesRepo = GetIt.instance<EmployeesRepo>();
  }

  Future<GetAllEmployeesResponse> getAllEmployees(GetAllEmployeesRequest request) {
    return employeesRepo.getAllEmployees(request);
  }

  Future<CreateEmployeeResponse> createEmployee(CreateEmployeeRequest request) {
    return employeesRepo.createEmployee(request);
  }

  Future<UpdateEmployeeResponse> updateEmployee(UpdateEmployeeRequest request) {
    return employeesRepo.updateEmployee(request);
  }

  Future<DeleteEmployeeResponse> deleteEmployee(DeleteEmployeeRequest request) {
    return employeesRepo.deleteEmployee(request);
  }
}
