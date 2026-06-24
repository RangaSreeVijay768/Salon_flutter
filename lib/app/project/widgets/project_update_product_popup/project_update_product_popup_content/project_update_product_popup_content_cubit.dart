import 'package:basic/app/project/request_response/update_product/update_product_request.dart';
import 'package:basic/app/project/request_response/update_product/update_product_response.dart';
import 'package:basic/app/project/services/products_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_update_product_popup_content_state.dart';

part 'project_update_product_popup_content_cubit.freezed.dart';

class ProjectUpdateProductPopupContentCubit
    extends BaseCubit<ProjectUpdateProductPopupContentState> {
  late ProductsService productsService;
  ProjectUpdateProductPopupContentCubit({required super.context}) : super(
      initialState: ProjectUpdateProductPopupContentState.initial(
          loadingButton: false)){
    productsService=GetIt.instance<ProductsService>();
  }


  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }


    UpdateProductRequest createRequestData({
      required String productId,
      required String name,
      required double price,
      required double quantity,
      required String description
      }) {
        final request = UpdateProductRequest(
          id: productId,
          name: name,
          price: price,
          quantity: quantity,
          description: description
        );
        return request;
      }

    Future<UpdateProductResponse> updateProduct(
          UpdateProductRequest request) async {
        return productsService.updateProduct(request).then((value) {
          emit(state.copyWith(
              updateProductResponse: value,
              updateProductStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(updateProductStatus: BooleanStatus.error));
          throw error;
        });
      }
}
