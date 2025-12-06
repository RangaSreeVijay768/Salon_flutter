import 'package:basic/app/project/request_response/create_customer/create_customer_request.dart';
import 'package:basic/app/project/request_response/create_customer/create_customer_response.dart';
import 'package:basic/app/project/request_response/delete_customer/delete_customer_request.dart';
import 'package:basic/app/project/request_response/delete_customer/delete_customer_response.dart';
import 'package:basic/app/project/request_response/get_all_customers/get_all_customers_request.dart';
import 'package:basic/app/project/request_response/get_all_customers/get_all_customers_response.dart';
import 'package:basic/app/project/request_response/update_customer/update_customer_request.dart';
import 'package:basic/app/project/request_response/update_customer/update_customer_response.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../repos/customers_repo.dart';


@singleton
class CustomersService {
  late CustomersRepo customersRepo;

  CustomersService() {
    customersRepo = GetIt.instance<CustomersRepo>();
  }


  Future<GetAllCustomersResponse> getAllCustomers(GetAllCustomersRequest request) {
    return customersRepo.getAllCustomers(request);
  }

  Future<CreateCustomerResponse> createCustomer(CreateCustomerRequest request) {
    return customersRepo.createCustomer(request);
  }

  Future<UpdateCustomerResponse> updateCustomer(UpdateCustomerRequest request) {
    return customersRepo.updateCustomer(request);
  }

  Future<DeleteCustomerResponse> deleteCustomer(DeleteCustomerRequest request) {
    return customersRepo.deleteCustomer(request);
  }

}
