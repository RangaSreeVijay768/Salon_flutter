import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import 'package:basic/app/project/models/customers_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_update_customer_popup_data.dart';
import 'project_update_customer_popup_content_controller.dart';
import 'project_update_customer_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';
import 'package:basic/app/themes/app_colors.dart';

class ProjectUpdateCustomerPopupContent
    extends BaseAlertPopupContent<ProjectUpdateCustomerPopupContentController,
        ProjectUpdateCustomerPopupContentCubit,
        ProjectUpdateCustomerPopupContentState,
        ProjectUpdateCustomerPopupData> {
  final Customers customer;

  ProjectUpdateCustomerPopupContent({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.customer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateCustomerPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateCustomerPopupContentCubit,
          ProjectUpdateCustomerPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);

          // Initialize customer data when state is first loaded
          if (state.customerName == null || state.mobileNumber == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              // Extract mobile number without country code
              String? mobileNumber = customer.contact;
              if (mobileNumber != null && mobileNumber.startsWith('91')) {
                mobileNumber = mobileNumber.substring(2);
              }

              getCubit(context).emitState(state.copyWith(
                customerName: customer.name,
                mobileNumber: mobileNumber,
              ));
            });
          }

          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Update Customer',
            submitButtonTitle: 'Update',
            body: Container(
              padding: edge_insets_16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Customer Icon Preview
                  Container(
                    margin: edge_insets_b_20,
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: borderRadius.br_12,
                            border: Border.all(
                              color: Colors.green.shade100,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.person_outline,
                            size: 30,
                            color: Colors.green.shade600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Update Customer',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Customer Name Field
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Customer Name',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          initialValue: customer.name,
                          decoration: InputDecoration(
                            hintText: 'Enter customer name',
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.green.shade500),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.person_outline,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(state.copyWith(customerName: value));
                          },
                        ),
                      ],
                    ),
                  ),

                  // Mobile Number Field with Country Code
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mobile Number',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            // Country Code Dropdown
                            Container(
                              width: 100,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: borderRadius.br_8,
                              ),
                              child: Padding(
                                padding: edge_insets_x_12.add(edge_insets_y_8),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          '🇮🇳',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                        SizedBox(width: 8),
                                        Text(
                                          '+91',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Icon(
                                      Icons.arrow_drop_down,
                                      color: Colors.grey.shade500,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 12),

                            // Mobile Number Input
                            Expanded(
                              child: TextFormField(
                                initialValue: customer.contact != null && customer.contact!.startsWith('91')
                                    ? customer.contact!.substring(2)
                                    : customer.contact ?? '',
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  hintText: 'Enter mobile number',
                                  border: OutlineInputBorder(
                                    borderRadius: borderRadius.br_8,
                                    borderSide: BorderSide(color: Colors.grey.shade300),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: borderRadius.br_8,
                                    borderSide: BorderSide(color: Colors.green.shade500),
                                  ),
                                  contentPadding: edge_insets_12,
                                  prefixIcon: Icon(
                                    Icons.phone_outlined,
                                    color: Colors.grey.shade500,
                                    size: 20,
                                  ),
                                ),
                                onChanged: (value) {
                                  getCubit(context).emitState(state.copyWith(mobileNumber: value));
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
            onSubmit: (state.updateCustomerStatus == BooleanStatus.pending ||
                state.loadingButton! ||
                state.customerName == null ||
                state.customerName!.trim().isEmpty)
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).updateCustomer(
                getCubit(context).createRequestData(
                  customerId: customer.id!,
                  name: state.customerName!,
                  contact: state.mobileNumber != null ? "91${state.mobileNumber}" : "",
                ),
              );
              await closePopup(context, PopupData(status: BooleanStatus.success));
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
  ProjectUpdateCustomerPopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUpdateCustomerPopupContentCubit cubit = ProjectUpdateCustomerPopupContentCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}