import 'package:basic/app/core/network/dio_client.dart';
import 'package:basic/app/core/api_url/api_url.dart';
import 'package:basic/app/project/request_response/create_product/create_product_request.dart';
import 'package:basic/app/project/request_response/create_product/create_product_response.dart';
import 'package:basic/app/project/request_response/delete_product/delete_product_request.dart';
import 'package:basic/app/project/request_response/delete_product/delete_product_response.dart';
import 'package:basic/app/project/request_response/get_all_products/get_all_products_request.dart';
import 'package:basic/app/project/request_response/get_all_products/get_all_products_response.dart';
import 'package:basic/app/project/request_response/update_product/update_product_request.dart';
import 'package:basic/app/project/request_response/update_product/update_product_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/error_logger.dart';

part 'products_repo.g.dart';

@RestApi()
abstract class ProductsRestClient {
  factory ProductsRestClient(Dio dio, {String baseUrl}) = _ProductsRestClient;

  @GET("/products/getAll")
  Future<GetAllProductsResponse> getAllProducts(@Body() GetAllProductsRequest request);

  @POST("/products/create")
  Future<CreateProductResponse> createProduct(@Body() CreateProductRequest request);

  @PUT("/products/update/{id}")
  Future<UpdateProductResponse> updateProduct(@Body() UpdateProductRequest request, @Path("id") String id,);

  @DELETE("/products/delete/{id}")
  Future<DeleteProductResponse> deleteProduct(@Body() DeleteProductRequest request, @Path("id") String id,);
}

@singleton
class ProductsRepo extends RestService {
  late ProductsRestClient productsRestClient;

  ProductsRepo() : super() {
    this.productsRestClient = ProductsRestClient(
      getDioClient(),
      baseUrl: ApiUrl.url,
    );
  }


  Future<GetAllProductsResponse> getAllProducts(
      GetAllProductsRequest request) {
    return productsRestClient.getAllProducts(request);
  }

  Future<CreateProductResponse> createProduct(CreateProductRequest request) {
    return productsRestClient.createProduct(request);
  }

  Future<UpdateProductResponse> updateProduct(
      UpdateProductRequest request) {
    return productsRestClient.updateProduct(request, request.id!);
  }

  Future<DeleteProductResponse> deleteProduct(
      DeleteProductRequest request) {
    return productsRestClient.deleteProduct(request, request.id!);
  }
}
