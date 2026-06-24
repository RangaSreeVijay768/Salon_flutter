import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_create_customer_popup_data.dart';
import 'project_create_customer_popup_content_controller.dart';
import 'project_create_customer_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';

import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectCreateCustomerPopupContent
    extends BaseAlertPopupContent<ProjectCreateCustomerPopupContentController,
        ProjectCreateCustomerPopupContentCubit,
        ProjectCreateCustomerPopupContentState,
        ProjectCreateCustomerPopupData> {
  ProjectCreateCustomerPopupContent(
      {Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCreateCustomerPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectCreateCustomerPopupContentCubit,
          ProjectCreateCustomerPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Add New Customer',
            submitButtonTitle: 'Create',
            body: Container(
              padding: edge_insets_16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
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
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Enter customer name',
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.blue.shade500),
                            ),
                            contentPadding: edge_insets_12,
                          ),
                          onChanged: (value) {
                            // Handle name input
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
                              child: TextField(
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  hintText: 'Enter mobile number',
                                  border: OutlineInputBorder(
                                    borderRadius: borderRadius.br_8,
                                    borderSide: BorderSide(color: Colors.grey.shade300),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: borderRadius.br_8,
                                    borderSide: BorderSide(color: Colors.blue.shade500),
                                  ),
                                  contentPadding: edge_insets_12,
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

                  // Birth Date Field (Optional)
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Birth Date (Optional)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            );
                            if (picked != null) {
                              getCubit(context)
                                  .emitState(state.copyWith(birthDate: picked));
                            }
                          },
                          child: InputDecorator(
                            decoration: InputDecoration(
                              hintText: 'Select birth date',
                              border: OutlineInputBorder(
                                borderRadius: borderRadius.br_8,
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: borderRadius.br_8,
                                borderSide: BorderSide(color: Colors.blue.shade500),
                              ),
                              contentPadding: edge_insets_12,
                              suffixIcon: Icon(
                                Icons.calendar_today,
                                color: Colors.grey.shade600,
                                size: 20,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  state.birthDate != null
                                      ? state.birthDate!.toLocal().toString().split(' ')[0]
                                      : 'Select birth date',
                                  style: TextStyle(
                                    color: state.birthDate != null
                                        ? Colors.black
                                        : Colors.grey.shade500,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Anniversary Date Field (Optional)
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Anniversary Date (Optional)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            );
                            if (picked != null) {
                              getCubit(context)
                                  .emitState(state.copyWith(anniversaryDate: picked));
                            }
                          },
                          child: InputDecorator(
                            decoration: InputDecoration(
                              hintText: 'Select anniversary date',
                              border: OutlineInputBorder(
                                borderRadius: borderRadius.br_8,
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: borderRadius.br_8,
                                borderSide: BorderSide(color: Colors.blue.shade500),
                              ),
                              contentPadding: edge_insets_12,
                              suffixIcon: Icon(
                                Icons.calendar_today,
                                color: Colors.grey.shade600,
                                size: 20,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  state.anniversaryDate != null
                                      ? state.anniversaryDate!.toLocal().toString().split(' ')[0]
                                      : 'Select anniversary date',
                                  style: TextStyle(
                                    color: state.anniversaryDate != null
                                        ? Colors.black
                                        : Colors.grey.shade500,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
            onSubmit: (state.createCustomerStatus == BooleanStatus.pending || state.loadingButton! || state.customerName == null || state.customerName!.trim().isEmpty)
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).createCustomer(getCubit(context).createRequestData(
                  name: state.customerName!,
                  contact: state.mobileNumber != null ? "91${state.mobileNumber}" : "",
                  birthDate: state.birthDate ?? null,
                  anniversaryDate: state.anniversaryDate ?? null
              ));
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
  ProjectCreateCustomerPopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCreateCustomerPopupContentCubit cubit = ProjectCreateCustomerPopupContentCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}