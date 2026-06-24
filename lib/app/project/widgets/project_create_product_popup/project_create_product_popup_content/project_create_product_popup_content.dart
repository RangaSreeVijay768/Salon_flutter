import 'package:basic/app/themes/app_colors.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_create_product_popup_data.dart';
import 'project_create_product_popup_content_controller.dart';
import 'project_create_product_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';
import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectCreateProductPopupContent
    extends BaseAlertPopupContent<
        ProjectCreateProductPopupContentController,
        ProjectCreateProductPopupContentCubit,
        ProjectCreateProductPopupContentState,
        ProjectCreateProductPopupData> {
  ProjectCreateProductPopupContent(
      {Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCreateProductPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectCreateProductPopupContentCubit,
          ProjectCreateProductPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Add New Product',
            submitButtonTitle: 'Create',
            body: Container(
              padding: edge_insets_16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Product Icon Preview
                  Container(
                    margin: edge_insets_b_20,
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: borderRadius.br_12,
                            border: Border.all(
                              color: Colors.blue.shade100,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            size: 30,
                            color: Colors.blue.shade500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Store Product',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Product Name Field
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
                        TextField(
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
                              BorderSide(color: Colors.blue.shade500),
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
                                state.copyWith(productName: value));
                          },
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Enter the product name',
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
                      // Product Price Field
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
                            TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'e.g., 299',
                                hintStyle: TextStyle(color: AppColors.grey5),
                                border: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.blue.shade500),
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
                                    state.copyWith(price: double.tryParse(value)));
                              },
                            ),
                          ],
                        ),
                      )),
                      SizedBox(width: 12,),
                      // Stock Field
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
                            TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'e.g., 50',
                                hintStyle: TextStyle(color: AppColors.grey5),
                                border: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: borderRadius.br_8,
                                  borderSide:
                                  BorderSide(color: Colors.blue.shade500),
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
                                    state.copyWith(stock: double.tryParse(value)));
                              },
                            ),
                          ],
                        ),
                      )),

                    ],
                  ),


                  // Description Field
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
                        TextField(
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
                              BorderSide(color: Colors.blue.shade500),
                            ),
                            contentPadding: edge_insets_12,
                          ),
                          onChanged: (value) {
                            getCubit(context)
                                .emitState(state.copyWith(description: value));
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            onSubmit: (state.loadingButton! ||
                state.productName == null ||
                state.productName!.trim().isEmpty || state.price == null || state.price!.toString().trim().isEmpty
            || state.stock == null || state.stock!.toString().trim().isEmpty || state.description == null || state.description!.trim().isEmpty)
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).createProduct(
                getCubit(context).createRequestData(
                  name: state.productName!,
                  price: state.price!,
                  stock: state.stock!,
                  description: state.description!,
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
  ProjectCreateProductPopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCreateProductPopupContentCubit cubit =
    ProjectCreateProductPopupContentCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
