import 'package:basic/app/project/models/records_models.dart';
import 'package:basic/app/project/request_response/create_record/create_record_request.dart';
import 'package:basic/app/project/request_response/update_record/update_record_request.dart';
import 'package:basic/app/project/request_response/update_record/update_record_response.dart';
import 'package:basic/app/project/services/records_service.dart';
import 'package:basic/app/project/widgets/project_customers_dropdown/project_customers_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_employees_dropdown/project_employees_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_products_dropdown/project_products_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_services_dropdown/project_services_dropdown_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_update_record_popup_content_state.dart';

part 'project_update_record_popup_content_cubit.freezed.dart';
class ProjectUpdateRecordPopupContentCubit
    extends BaseCubit<ProjectUpdateRecordPopupContentState> {
  late RecordsService recordsService;

  ProjectUpdateRecordPopupContentCubit({
    required super.context,
    required double amount,
    required Records record,
  }) : super(initialState: ProjectUpdateRecordPopupContentState.initial(
    loadingButton: false,
    amount: amount,
  )) {
    recordsService = GetIt.instance<RecordsService>();

    final productIds = record.product?.map((p) => p.id!).toList() ?? [];

    // Initialize qty map from record
    final qtyMap = <String, int>{};
    for (var p in record.product ?? []) {
      qtyMap[p.id!] = p.quantity?.toInt() ?? 1;
    }

    emit(state.copyWith(
      projectProductsDropdownState: ProjectProductsDropdownState.initial(
        productIds: productIds,
      ),
      productQty: qtyMap,
    ));
  }

  // Add this new method
  void updateProductsDropdownState(ProjectProductsDropdownState dropdownState) {
    final newProductIds = dropdownState.productIds ?? [];

    // Create a new qty map: keep existing quantities for kept products
    final newQtyMap = <String, int>{};
    for (final id in newProductIds) {
      // Preserve existing qty if available, otherwise default to 1
      newQtyMap[id!] = state.productQty?[id] ?? 1;
    }

    emit(state.copyWith(
      projectProductsDropdownState: dropdownState,
      productQty: newQtyMap,
    ));
  }

  // Keep your existing methods...
  setLoadingButtonStatus(bool? val) {
    emitState(state.copyWith(loadingButton: val));
  }

  UpdateRecordRequest createRequestData({
    required String recordId,
    required String customerId,
    required List<String?> serviceId,
    required List<String?> employeeId,
    required DateTime date,
    required double amount,
    required String paymentStatus,
    required String paymentType,
    required List<ProductList> productList,
  }) {
    return UpdateRecordRequest(
      id: recordId,
      customerId: customerId,
      serviceId: serviceId,
      employeeId: employeeId,
      date: date,
      amount: amount,
      paymentStatus: paymentStatus,
      paymentType: paymentType,
      productList: productList,
    );
  }

  Future<UpdateRecordResponse> updateRecord(UpdateRecordRequest request) async {
    return recordsService.updateRecord(request).then((value) {
      emit(state.copyWith(
        updateRecordResponse: value,
        updateRecordStatus: BooleanStatus.success,
      ));
      return value;
    }).catchError((error) {
      emit(state.copyWith(updateRecordStatus: BooleanStatus.error));
      throw error;
    });
  }
}