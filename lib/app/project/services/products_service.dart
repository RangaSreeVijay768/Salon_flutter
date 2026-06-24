import 'package:basic/app/project/request_response/create_product/create_product_request.dart';
import 'package:basic/app/project/request_response/create_product/create_product_response.dart';
import 'package:basic/app/project/request_response/delete_product/delete_product_request.dart';
import 'package:basic/app/project/request_response/delete_product/delete_product_response.dart';
import 'package:basic/app/project/request_response/get_all_products/get_all_products_request.dart';
import 'package:basic/app/project/request_response/get_all_products/get_all_products_response.dart';
import 'package:basic/app/project/request_response/update_product/update_product_request.dart';
import 'package:basic/app/project/request_response/update_product/update_product_response.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../repos/products_repo.dart';


@singleton
class ProductsService {
  late ProductsRepo productsRepo;

  ProductsService() {
    productsRepo = GetIt.instance<ProductsRepo>();
  }

  Future<GetAllProductsResponse> getAllProducts(
      GetAllProductsRequest request) {
    return productsRepo.getAllProducts(request);
  }

  Future<CreateProductResponse> createProduct(CreateProductRequest request) {
    return productsRepo.createProduct(request);
  }

  Future<UpdateProductResponse> updateProduct(
      UpdateProductRequest request) {
    return productsRepo.updateProduct(request);
  }

  Future<DeleteProductResponse> deleteProduct(
      DeleteProductRequest request) {
    return productsRepo.deleteProduct(request);
  }

}
