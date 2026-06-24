 import 'package:basic/app/project/request_response/delete_product/delete_product_request.dart';
import 'package:basic/app/project/request_response/delete_product/delete_product_response.dart';
import 'package:basic/app/project/services/products_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_delete_product_popup_content_state.dart';

part 'project_delete_product_popup_content_cubit.freezed.dart';

class ProjectDeleteProductPopupContentCubit
    extends BaseCubit<ProjectDeleteProductPopupContentState> {
  late ProductsService productsService;
  ProjectDeleteProductPopupContentCubit({required super.context}) : super(
      initialState: ProjectDeleteProductPopupContentState.initial(
          loadingButton: false)){
    productsService=GetIt.instance<ProductsService>();
  }

  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    DeleteProductRequest createRequestData({
      required String productId
      }) {
        final request = DeleteProductRequest(id: productId);
        return request;
      }

    Future<DeleteProductResponse> deleteProduct(
          DeleteProductRequest request) async {
        return productsService.deleteProduct(request).then((value) {
          emit(state.copyWith(
              deleteProductResponse: value,
              deleteProductStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(deleteProductStatus: BooleanStatus.error));
          throw error;
        });
      }
}
