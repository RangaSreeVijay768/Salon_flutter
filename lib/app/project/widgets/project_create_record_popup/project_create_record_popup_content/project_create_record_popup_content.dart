import 'package:basic/app/project/models/customers_models.dart';
import 'package:basic/app/project/models/employees_models.dart';
import 'package:basic/app/project/models/products_models.dart';
import 'package:basic/app/project/models/services_models.dart';
import 'package:basic/app/project/request_response/create_record/create_record_request.dart';
import 'package:basic/app/project/widgets/project_customers_dropdown/project_customers_dropdown.dart';
import 'package:basic/app/project/widgets/project_employees_dropdown/project_employees_dropdown.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services_controller.dart';
import 'package:basic/app/project/widgets/project_products_dropdown/project_products_dropdown.dart';
import 'package:basic/app/project/widgets/project_services_dropdown/project_services_dropdown.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:basic/app/themes/input_styles.dart';
import 'package:basic/app/themes/loading_widget.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_create_record_popup_data.dart';
import 'project_create_record_popup_content_controller.dart';
import 'project_create_record_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';

import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectCreateRecordPopupContent
    extends BaseAlertPopupContent<ProjectCreateRecordPopupContentController,
        ProjectCreateRecordPopupContentCubit,
        ProjectCreateRecordPopupContentState,
        ProjectCreateRecordPopupData> {
  List<Customers> customers;
  List<Services> services;
  List<Employees> employees;
  List<Products> products;
  ProjectCreateRecordPopupContent(
      {Key? key, super.controller, super.onStateChanged, required this.employees, required this.services, required this.customers, required this.products})
      : super(key: key);
  ProjectGetAllCustomersController projectGetAllCustomersController = ProjectGetAllCustomersController();
  ProjectGetAllServicesController projectGetAllServicesController = ProjectGetAllServicesController();
  ProjectGetAllEmployeesController projectGetAllEmployeesController = ProjectGetAllEmployeesController();

  final List<ButtonSegment<String>> paymentOptions = [
    ButtonSegment(value: "Cash", label: Text("Cash")),
    ButtonSegment(value: "Card", label: Text("Card")),
    ButtonSegment(value: "UPI", label: Text("UPI")),
    ButtonSegment(value: "Pending", label: Text("Pending")),
  ];


  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCreateRecordPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectCreateRecordPopupContentCubit,
          ProjectCreateRecordPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          String displayDate;
          final now = DateTime.now();
          final today = DateTime(now.year, now.month, now.day);
          final yesterday = today.subtract(const Duration(days: 1));
          final selected = DateTime(
            state.selectedDate!.year,
            state.selectedDate!.month,
            state.selectedDate!.day,
          );

          if (selected == today) {
            displayDate = "Today";
          } else if (selected == yesterday) {
            displayDate = "Yesterday";
          } else {
            displayDate = DateFormat('dd-MM-yyyy').format(state.selectedDate!);
          }

          TextEditingController dateController = TextEditingController(text: displayDate);

          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Title',
            submitButtonTitle: 'Create',
            body: Container(
              padding: edge_insets_12,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: TextStyle(color: AppColors.bgPrimary, fontWeight: Fonts.f500),
                          controller: dateController,
                          readOnly: true, // prevent keyboard from opening
                          decoration: InputStyles.formTemplateInput(hintText: "Select Date").copyWith(
                            labelText: "Select Date",
                            prefixIcon: Icon(Icons.calendar_month),
                          ),
                          onTap: () async {
                            final pickedDate = await showDatePicker(
                              context: context,
                              initialDate: state.selectedDate,
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now(),
                            );
                            if (pickedDate != null) {
                              getCubit(context).emitState(state.copyWith(selectedDate: pickedDate));

                              final now = DateTime.now();
                              final today = DateTime(now.year, now.month, now.day);
                              final yesterday = today.subtract(const Duration(days: 1));

                              String displayDate;
                              if (pickedDate.isAtSameMomentAs(today)) {
                                displayDate = "Today";
                              } else if (pickedDate.isAtSameMomentAs(yesterday)) {
                                displayDate = "Yesterday";
                              } else {
                                displayDate = DateFormat('dd-MM-yyyy').format(pickedDate);
                              }

                              dateController.text = displayDate;
                            }
                          },
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(child: TextFormField(
                        style: TextStyle(color: AppColors.bgPrimary, fontWeight: Fonts.f500),
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        onChanged: (amount){
                          if (amount.trim().isEmpty) {
                            getCubit(context).emitState(state.copyWith(amount: null));
                          } else {
                            final parsed = double.tryParse(amount);
                            getCubit(context).emitState(state.copyWith(amount: parsed));
                          }
                        },
                        decoration: InputStyles.formTemplateInput(hintText: "Amount").copyWith(
                            labelText: "Amount",
                            prefixIcon: Icon(Icons.currency_rupee),
                        ),
                      )),
                    ],
                  ),
                  SizedBox(height: 12,),
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: ProjectCustomersDropdown(
                            customers: customers,
                            onStateChanged: (projectCustomersDropdownState){
                              getCubit(context).emitState(state.copyWith(projectCustomersDropdownState: projectCustomersDropdownState));
                            },
                          )),
                        ],
                      ),
                      SizedBox(height: 12,),
                      Row(
                        children: [
                          Expanded(child: ProjectServicesDropdown(
                            services: services,
                            onStateChanged: (projectServicesDropdownState){
                              getCubit(context).emitState(state.copyWith(projectServicesDropdownState: projectServicesDropdownState));
                            },
                          )),
                          SizedBox(width: 10,),
                          Expanded(child: ProjectEmployeesDropdown(
                            employees: employees,
                            onStateChanged: (projectEmployeesDropdownState){
                              getCubit(context).emitState(state.copyWith(projectEmployeesDropdownState: projectEmployeesDropdownState));
                            },
                          )),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Payment Type buttons
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Payment:",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 8),
                          SegmentedButton<String>(
                            segments: paymentOptions,
                            style: SegmentedButton.styleFrom(
                                shape: RoundedRectangleBorder(borderRadius: borderRadius.br_5)
                            ),
                            showSelectedIcon: false,
                            selected: <String>{state.selectedPayment},
                            onSelectionChanged: (newSelection) {
                              getCubit(context).emitState(state.copyWith(selectedPayment: newSelection.first));
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 12,),
                      Row(
                        children: [
                          Expanded(child: ProjectProductsDropdown(
                            products: products.where((product) => (product.quantity?.toInt() ?? 0) >= 1).toList(),
                            onStateChanged: (projectProductsDropdownState){
                              getCubit(context).emitState(state.copyWith(projectProductsDropdownState: projectProductsDropdownState));
                            },
                          )),
                        ],
                      ),
                      if (state.projectProductsDropdownState?.productIds !=
                          null &&
                          state.projectProductsDropdownState!.productIds!
                              .isNotEmpty)
                        Container(
                          margin: const EdgeInsets.only(top: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: AppColors.bgPrimary01.withOpacity(
                                      0.08),
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Text(
                                      "Products",
                                      style: TextStyle(
                                        fontSize: Fonts.fontSize15,
                                        fontWeight: Fonts.f600,
                                        color: AppColors.textHeading,
                                      ),
                                    ),
                                    Text(
                                      "Qty",
                                      style: TextStyle(
                                        fontSize: Fonts.fontSize13,
                                        fontWeight: Fonts.f500,
                                        color: AppColors.grey6,
                                      ),
                                    ),
                                    Text(
                                      "Total",
                                      style: TextStyle(
                                        fontSize: Fonts.fontSize13,
                                        fontWeight: Fonts.f500,
                                        color: AppColors.grey6,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Product Rows
                              ...state.projectProductsDropdownState!.productIds!
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                final index = entry.key;
                                final id = entry.value;

                                final product = products.firstWhere((p) =>
                                p.id == id);
                                final maxQty = product.quantity?.toInt() ?? 0;

                                // Default qty = 1
                                final qty = state.productQty?[id] ?? 1;

                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 16),
                                  decoration: BoxDecoration(
                                    color: index.isEven
                                        ? Colors.white
                                        : AppColors.grey1.withOpacity(0.1),
                                    border: Border(
                                      bottom: BorderSide(
                                        color: AppColors.grey3.withOpacity(
                                            0.15),
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      // Product Name & Price
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment
                                            .start,
                                        children: [
                                          Text(
                                            product.name ?? "",
                                            style: TextStyle(
                                              fontSize: Fonts.fontSize14,
                                              fontWeight: Fonts.f500,
                                              color: AppColors.textHeading,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            "₹${product.price?.toStringAsFixed(
                                                2) ?? "0.00"}",
                                            style: TextStyle(
                                              fontSize: Fonts.fontSize12,
                                              color: AppColors.grey6,
                                            ),
                                          ),
                                        ],
                                      ),

                                      // Quantity Selector
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppColors.grey3.withOpacity(
                                                0.3),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                              8),
                                        ),
                                        child: Row(
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                  Icons.remove, size: 16),
                                              color: qty > 1
                                                  ? AppColors.bgPrimary
                                                  : AppColors.grey4,
                                              onPressed: qty > 1
                                                  ? () {
                                                final newQtyMap =
                                                Map<String, int>.from(
                                                    state.productQty ?? {});
                                                newQtyMap[id!] = qty - 1;
                                                getCubit(context).emitState(
                                                  state.copyWith(
                                                      productQty: newQtyMap),
                                                );
                                              }
                                                  : null,
                                            ),
                                            Text(
                                              qty.toString(),
                                              style: TextStyle(
                                                fontSize: Fonts.fontSize14,
                                                fontWeight: Fonts.f600,
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                  Icons.add, size: 16),
                                              color: qty < maxQty
                                                  ? AppColors.bgPrimary
                                                  : AppColors.grey4,
                                              onPressed: qty < maxQty
                                                  ? () {
                                                final newQtyMap =
                                                Map<String, int>.from(
                                                    state.productQty ?? {});
                                                newQtyMap[id!] = qty + 1;
                                                getCubit(context).emitState(
                                                  state.copyWith(
                                                      productQty: newQtyMap),
                                                );
                                              }
                                                  : null,
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Total Price
                                      Text(
                                        "₹${(product.price! * qty)
                                            .toStringAsFixed(2)}",
                                        style: TextStyle(
                                          fontSize: Fonts.fontSize14,
                                          fontWeight: Fonts.f600,
                                          color: AppColors.bgPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ],
                          ),
                        )

                    ],
                  ),




                ],
              ),
            ),
            onSubmit: (state.amount == null
                || state.selectedDate == null || state.loadingButton! ||
                state.projectCustomersDropdownState?.customerId == null ||
                state.projectEmployeesDropdownState?.employeeIds == null || state.projectEmployeesDropdownState!.employeeIds!.isEmpty ||
                state.projectServicesDropdownState?.serviceIds == null || state.projectServicesDropdownState!.serviceIds!.isEmpty || state.selectedPayment.isEmpty)
                ? null
                : () async {
              getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).createRecord(getCubit(context).createRequestData(
                customerId: state.projectCustomersDropdownState!.customerId!,
                employeeId: state.projectEmployeesDropdownState!.employeeIds!,
                serviceId: state.projectServicesDropdownState!.serviceIds!,
                amount: state.amount!,
                date: state.selectedDate!,
                paymentType: state.selectedPayment.trim().toLowerCase(),
                paymentStatus: state.selectedPayment.trim().toLowerCase() == "pending" ? "Pending" : "Paid",
                productList: state.projectProductsDropdownState?.productIds?.map((id) {
                  return ProductList(
                    productId: id,
                    qty: state.productQty?[id] ?? 1,
                  );
                }).toList() ?? []
              ));
              getCubit(context).setLoadingButtonStatus(false);
              closePopup(context, PopupData(status: BooleanStatus.success));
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
  ProjectCreateRecordPopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCreateRecordPopupContentCubit cubit = ProjectCreateRecordPopupContentCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}


