import 'package:basic/app/project/request_response/get_all_products/get_all_products_request.dart';
import 'package:basic/app/project/request_response/get_all_products/get_all_products_response.dart';
import 'package:basic/app/project/services/products_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_get_all_products_state.dart';
part 'project_get_all_products_cubit.freezed.dart';

class ProjectGetAllProductsCubit extends BaseCubit<ProjectGetAllProductsState> {
  late ProductsService productsService;
ProjectGetAllProductsCubit({required super.context}) : super(initialState:ProjectGetAllProductsState.initial()){
  productsService=GetIt.instance<ProductsService>();
  getAllProducts(createRequestData());
}

  GetAllProductsRequest createRequestData() {
      final request = GetAllProductsRequest();
      return request;
    }

  Future<GetAllProductsResponse> getAllProducts(
        GetAllProductsRequest request) async {
      return productsService.getAllProducts(request).then((value) {
        emit(state.copyWith(
            getAllProductsResponse: value,
            getAllProductsStatus: BooleanStatus.success));
        return Future.value(value);
      }).catchError((error) {
        emit(state.copyWith(getAllProductsStatus: BooleanStatus.error));
        throw error;
      });
    }
}