import 'package:basic/app/project/models/products_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_update_product_popup_data.dart';
import 'project_update_product_popup_content_controller.dart';
import 'project_update_product_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';
import 'package:basic/app/themes/app_colors.dart';

import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectUpdateProductPopupContent
    extends BaseAlertPopupContent<
        ProjectUpdateProductPopupContentController,
        ProjectUpdateProductPopupContentCubit,
        ProjectUpdateProductPopupContentState,
        ProjectUpdateProductPopupData> {
  final Products product;

  ProjectUpdateProductPopupContent({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateProductPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateProductPopupContentCubit,
          ProjectUpdateProductPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);

          // Initialize product data when popup loads
          if (state.productName == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              getCubit(context).emitState(
                state.copyWith(
                  productName: product.name,
                  price: product.price,
                  quantity: product.quantity,
                  description: product.description ?? '',
                ),
              );
            });
          }

          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Update Product',
            submitButtonTitle: 'Update',
            body: Container(
              padding: edge_insets_16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Product Icon
                  Container(
                    margin: edge_insets_b_20,
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: borderRadius.br_12,
                            border: Border.all(
                              color: Colors.orange.shade100,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            size: 30,
                            color: Colors.orange.shade500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Update Product',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Product Name
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Product Name',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          initialValue: product.name,
                          decoration: InputDecoration(
                            hintText: 'e.g., Shampoo, Facewash',
                            hintStyle: TextStyle(color: AppColors.grey5),
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide:
                              BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide:
                              BorderSide(color: Colors.orange.shade500),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.shopping_cart_outlined,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(
                              state.copyWith(productName: value),
                            );
                          },
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Update the product name',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Row(
                    children: [
                      // Price
                      Expanded(child: Container(
                        margin: edge_insets_b_16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Price',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            SizedBox(height: 8),
                            TextFormField(
                              initialValue: product.price?.toStringAsFixed(0) ?? "0",
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: '0',
                                hintStyle: TextStyle(color: AppColors.grey5),
                                border: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.orange.shade500),
                                ),
                                contentPadding: edge_insets_12,
                                prefixIcon: Icon(
                                  Icons.currency_rupee,
                                  color: Colors.grey.shade500,
                                  size: 20,
                                ),
                              ),
                              onChanged: (value) {
                                getCubit(context).emitState(
                                  state.copyWith(price: double.tryParse(value)),
                                );
                              },
                            ),
                          ],
                        ),
                      )),
                      SizedBox(width: 12,),
                      // Stock
                      Expanded(child: Container(
                        margin: edge_insets_b_16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Stock Quantity',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            SizedBox(height: 8),
                            TextFormField(
                              initialValue: product.quantity?.toStringAsFixed(0) ?? "0",
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: '0',
                                hintStyle: TextStyle(color: AppColors.grey5),
                                border: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.orange.shade500),
                                ),
                                contentPadding: edge_insets_12,
                                prefixIcon: Icon(
                                  Icons.inventory_2_outlined,
                                  color: Colors.grey.shade500,
                                  size: 20,
                                ),
                              ),
                              onChanged: (value) {
                                getCubit(context).emitState(
                                  state.copyWith(quantity: double.tryParse(value)),
                                );
                              },
                            ),
                          ],
                        ),
                      )),
                    ],
                  ),
                  // Description
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          initialValue: product.description ?? "",
                          minLines: 2,
                          maxLines: 8,
                          decoration: InputDecoration(
                            hintText: 'Short description...',
                            hintStyle: TextStyle(color: AppColors.grey5),
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide:
                              BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide:
                              BorderSide(color: Colors.orange.shade500),
                            ),
                            contentPadding: edge_insets_12,
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(
                              state.copyWith(description: value),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            onSubmit: (state.updateProductStatus == BooleanStatus.pending ||
                state.loadingButton! ||
                state.productName == null ||
                state.productName!.trim().isEmpty)
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).updateProduct(
                getCubit(context).createRequestData(
                  productId: product.id!,
                  name: state.productName!,
                  price: state.price ?? 0,
                  quantity: state.quantity ?? 0,
                  description: state.description ?? '',
                ),
              );
              await closePopup(
                  context, PopupData(status: BooleanStatus.success));
            },
            onClosed: () {
              closePopup(context, PopupData(status: BooleanStatus.closed));
            },
          );
        },
      ),
    );
  }

  @override
  ProjectUpdateProductPopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUpdateProductPopupContentCubit cubit = ProjectUpdateProductPopupContentCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
