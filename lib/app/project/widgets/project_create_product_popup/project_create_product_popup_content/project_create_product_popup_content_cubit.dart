import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/request_response/create_product/create_product_request.dart';
import 'package:basic/app/project/request_response/create_product/create_product_response.dart';
import 'package:basic/app/project/services/products_service.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_create_product_popup_content_state.dart';
part 'project_create_product_popup_content_cubit.freezed.dart';

class ProjectCreateProductPopupContentCubit extends BaseCubit<ProjectCreateProductPopupContentState> {
  late ProductsService productsService;
  ProjectCreateProductPopupContentCubit({required super.context}) : super(initialState:ProjectCreateProductPopupContentState.initial(loadingButton: false)){
    productsService=GetIt.instance<ProductsService>();
  }
  
  
  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

    CreateProductRequest createRequestData({
      required String name,
      required double price,
      required double stock,
      required String description
      }) {
        final request = CreateProductRequest(
          name: name,
          price: price,
          stock: stock,
          description: description,
          userId: AuthenticationUtils.loggedUser!.user!.id
        );
        return request;
      }

    Future<CreateProductResponse> createProduct(
          CreateProductRequest request) async {
        return productsService.createProduct(request).then((value) {
          emit(state.copyWith(
              createProductResponse: value,
              createProductStatus: BooleanStatus.success));
          return Future.value(value);
        }).catchError((error) {
          emit(state.copyWith(createProductStatus: BooleanStatus.error));
          throw error;
        });
      }
}
