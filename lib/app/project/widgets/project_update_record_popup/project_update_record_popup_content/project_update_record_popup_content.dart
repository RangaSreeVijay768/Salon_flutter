import 'package:basic/app/project/models/products_models.dart';
import 'package:basic/app/project/models/records_models.dart';
import 'package:basic/app/project/models/customers_models.dart';
import 'package:basic/app/project/models/employees_models.dart';
import 'package:basic/app/project/models/services_models.dart';
import 'package:basic/app/project/request_response/create_record/create_record_request.dart';
import 'package:basic/app/project/widgets/project_customers_dropdown/project_customers_dropdown.dart';
import 'package:basic/app/project/widgets/project_employees_dropdown/project_employees_dropdown.dart';
import 'package:basic/app/project/widgets/project_products_dropdown/project_products_dropdown.dart';
import 'package:basic/app/project/widgets/project_products_dropdown/project_products_dropdown_cubit.dart';
import 'package:basic/app/project/widgets/project_services_dropdown/project_services_dropdown.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:basic/app/themes/input_styles.dart';
import 'package:intl/intl.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_update_record_popup_data.dart';
import 'project_update_record_popup_content_controller.dart';
import 'project_update_record_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';
import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectUpdateRecordPopupContent
    extends BaseAlertPopupContent<ProjectUpdateRecordPopupContentController,
        ProjectUpdateRecordPopupContentCubit,
        ProjectUpdateRecordPopupContentState,
        ProjectUpdateRecordPopupData> {
  Records record;
  List<Customers> customers;
  List<Services> services;
  List<Employees> employees;
  List<Products> products;

  ProjectUpdateRecordPopupContent({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.record,
    required this.customers,
    required this.services,
    required this.employees,
    required this.products
  }) : super(key: key);

  final List<ButtonSegment<String>> paymentOptions = [
    ButtonSegment(value: "Cash", label: Text("Cash")),
    ButtonSegment(value: "Card", label: Text("Card")),
    ButtonSegment(value: "UPI", label: Text("UPI")),
    ButtonSegment(value: "Pending", label: Text("Pending")),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateRecordPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateRecordPopupContentCubit,
          ProjectUpdateRecordPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);

          // pick from state if available else record
          final selectedDate = state.selectedDate ?? record.date!;
          String displayDate = DateFormat('dd-MM-yyyy').format(selectedDate);

          final now = DateTime.now();
          final today = DateTime(now.year, now.month, now.day);
          final yesterday = today.subtract(const Duration(days: 1));

          if (selectedDate.isAtSameMomentAs(today)) {
            displayDate = "Today";
          } else if (selectedDate.isAtSameMomentAs(yesterday)) {
            displayDate = "Yesterday";
          }

          final bool areAllProductsAvailable =
              record.product != null &&
                  record.product!.isNotEmpty &&
                  record.product!.every(
                        (p) => products.any((prod) => prod.id == p.id),
                  );
          final bool hasNoProductsInRecord =
              record.product == null || record.product!.isEmpty;

          TextEditingController dateController = TextEditingController(text: displayDate);

          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Update Record',
            submitButtonTitle: 'Update',
            body: Container(
              padding: edge_insets_12,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: TextStyle(
                              color: AppColors.bgPrimary,
                              fontWeight: Fonts.f500),
                          controller: dateController,
                          readOnly: true,
                          decoration:
                          InputStyles.formTemplateInput(hintText: "Select Date")
                              .copyWith(
                            labelText: "Select Date",
                            prefixIcon: Icon(Icons.calendar_month),
                          ),
                          onTap: () async {
                            final pickedDate = await showDatePicker(
                              context: context,
                              initialDate: selectedDate,
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now(),
                            );
                            if (pickedDate != null) {
                              getCubit(context).emitState(
                                  state.copyWith(selectedDate: pickedDate));
                            }
                          },
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          initialValue: (state.amount ?? record.amount!).toString(),
                          style: TextStyle(
                              color: AppColors.bgPrimary,
                              fontWeight: Fonts.f500),
                          keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                          onChanged: (amount) {
                            if (amount.trim().isEmpty) {
                              getCubit(context)
                                  .emitState(state.copyWith(amount: null));
                            } else {
                              final parsed = double.tryParse(amount);
                              getCubit(context)
                                  .emitState(state.copyWith(amount: parsed));
                            }
                          },
                          decoration: InputStyles.formTemplateInput(
                              hintText: "Amount")
                              .copyWith(
                            labelText: "Amount",
                            prefixIcon: Icon(Icons.currency_rupee),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: record.customer?.id != null &&
                                customers.any((c) => c.id == record.customer!.id)
                                ? ProjectCustomersDropdown(
                              customers: customers,
                              initialId: record.customer!.id,
                              onStateChanged: (projectCustomersDropdownState) {
                                getCubit(context).emitState(
                                  state.copyWith(
                                    projectCustomersDropdownState:
                                    projectCustomersDropdownState,
                                  ),
                                );
                              },
                            )
                                : TextFormField(
                              enabled: false,
                              decoration: InputStyles.formTemplateInput(
                                hintText: "customer name",
                              ),
                              initialValue: record.customer?.name ?? "",
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: record.service != null &&
                                record.service!.isNotEmpty &&
                                record.service!
                                    .every((s) => services.any((srv) => srv.id == s.id))
                                ? ProjectServicesDropdown(
                              services: services,
                              initialIds: record.service!.map((s) => s.id!).toList(),
                              onStateChanged: (projectServicesDropdownState) {
                                getCubit(context).emitState(
                                  state.copyWith(
                                    projectServicesDropdownState:
                                    projectServicesDropdownState,
                                  ),
                                );
                              },
                            )
                                : TextFormField(
                              enabled: false,
                              decoration: InputStyles.formTemplateInput(
                                hintText: "service name",
                              ),
                              initialValue: record.service!
                                  .map((s) => s.name!)
                                  .join(', ')
                                  .toString(),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: record.employee != null &&
                                record.employee!.isNotEmpty &&
                                record.employee!
                                    .every((e) => employees.any((emp) => emp.id == e.id))
                                ? ProjectEmployeesDropdown(
                              employees: employees,
                              initialIds: record.employee!.map((e) => e.id).toList(),
                              onStateChanged: (projectEmployeesDropdownState) {
                                getCubit(context).emitState(
                                  state.copyWith(
                                    projectEmployeesDropdownState:
                                    projectEmployeesDropdownState,
                                  ),
                                );
                              },
                            )
                                : TextFormField(
                              enabled: false,
                              decoration: InputStyles.formTemplateInput(
                                hintText: "employee name",
                              ),
                              initialValue: record.employee!
                                  .map((e) => e.name!)
                                  .join(', ')
                                  .toString(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Payment:",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                      SizedBox(height: 8),
                      SegmentedButton<String>(
                        segments: paymentOptions,
                        style: SegmentedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: borderRadius.br_5),
                        ),
                        showSelectedIcon: false,
                        selected: <String>{
                          state.selectedPayment
                              ?? record.paymentType!.trim().toLowerCase().replaceFirst(record.paymentType!.trim().toLowerCase()[0], record.paymentType!.trim().toLowerCase()[0].toUpperCase())
                        },
                        onSelectionChanged: (newSelection) {
                          getCubit(context).emitState(state.copyWith(
                              selectedPayment: newSelection.first));
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: (areAllProductsAvailable || hasNoProductsInRecord)
                            ? () {
                          // Get IDs of products already in this record
                          final Set<String> recordProductIds = record.product
                              ?.where((p) => p.id != null)
                              .map((p) => p.id!)
                              .toSet() ??
                              {};

                          // Filter products: either in-stock OR already in record
                          final List<Products> availableProducts = products.where((product) {
                            final bool inStock = (product.quantity ?? 0) >= 1;
                            final bool inRecord = recordProductIds.contains(product.id);
                            return inStock || inRecord;
                          }).toList();

                          if (availableProducts.isEmpty) {
                            return Center(
                              child: Text(
                                "No products available",
                                style: TextStyle(
                                  color: AppColors.grey6,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            );
                          }

                          return ProjectProductsDropdown(
                            products: availableProducts,
                            initialIds: recordProductIds.toList(),
                            onStateChanged: (projectProductsDropdownState) {
                              getCubit(context).updateProductsDropdownState(projectProductsDropdownState);
                              },
                          );
                        }()
                            : TextFormField(
                          enabled: false,
                          decoration: InputStyles.formTemplateInput(
                            hintText: "products",
                          ),
                          initialValue: record.product!
                              .map((p) => p.name ?? "")
                              .join(", "),
                        ),
                      ),
                    ],
                  ),

                  if (state.projectProductsDropdownState?.productIds != null &&
                      state.projectProductsDropdownState!.productIds!.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(
                              color: AppColors.bgPrimary01.withOpacity(0.08),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

                          ...state.projectProductsDropdownState!.productIds!.asMap().entries.map((entry) {
                            final index = entry.key;
                            final id = entry.value;
                            final product = products.firstWhere((p) => p.id == id, orElse: () => Products(quantity: 0));
                            final recordQty = record.product?.firstWhere(
                                  (x) => x.id == id,
                              orElse: () => Products(quantity: 0),
                            ).quantity ?? 0;
                            final maxQty = (product.quantity ?? 0) + recordQty;
                            final qty = state.productQty?[id] ?? recordQty;

                            return Container(
                              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                              decoration: BoxDecoration(
                                color: index.isEven ? Colors.white : AppColors.grey1.withOpacity(0.1),
                                border: Border(
                                  bottom: BorderSide(color: AppColors.grey3.withOpacity(0.15)),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // Product Name and Price
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${product.name}",
                                        style: TextStyle(
                                          fontSize: Fonts.fontSize14,
                                          fontWeight: Fonts.f500,
                                          color: AppColors.textHeading,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        "₹${product.price?.toStringAsFixed(2) ?? "0.00"}",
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
                                      border: Border.all(color: AppColors.grey3.withOpacity(0.3)),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      // mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: Icon(Icons.remove, size: 16),
                                          color: qty.toInt() > 1 ? AppColors.bgPrimary : AppColors.grey4,
                                          onPressed: qty.toInt() > 1
                                              ? () {
                                            final newQtyMap = Map<String, int>.from(state.productQty ?? {});
                                            newQtyMap[id!] = qty.toInt() - 1;
                                            getCubit(context).emitState(state.copyWith(productQty: newQtyMap));
                                          }
                                              : null,
                                        ),

                                        Text(
                                          qty.toStringAsFixed(0),
                                          style: TextStyle(
                                            fontSize: Fonts.fontSize14,
                                            fontWeight: Fonts.f600,
                                          ),
                                        ),

                                        IconButton(
                                          icon: Icon(Icons.add, size: 16),
                                          color: qty.toInt() < maxQty ? AppColors.bgPrimary : AppColors.grey4,
                                          onPressed: qty.toInt() < maxQty
                                              ? () {
                                            final newQtyMap = Map<String, int>.from(state.productQty ?? {});
                                            newQtyMap[id!] = qty.toInt() + 1;
                                            getCubit(context).emitState(state.copyWith(productQty: newQtyMap));
                                          }
                                              : null,
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Total Price
                                  Container(
                                    child: Text(
                                      "₹${((product.price ?? 0) * qty).toStringAsFixed(2)}",
                                      style: TextStyle(
                                        fontSize: Fonts.fontSize14,
                                        fontWeight: Fonts.f600,
                                        color: AppColors.bgPrimary,
                                      ),
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            onSubmit: (state.loadingButton! ||
                (state.amount == null) ||
                (state.selectedDate == null && record.date == null) ||
                (state.projectCustomersDropdownState?.customerId == null &&
                    record.customer == null) ||
                (state.projectEmployeesDropdownState?.employeeIds == null &&
                    record.employee == null) ||
                (state.projectServicesDropdownState?.serviceIds == null &&
                    record.service == null) ||
                ((state.selectedPayment == null || state.selectedPayment!.isEmpty) &&
                    (record.paymentType == null ||
                        record.paymentType!.isEmpty)) ||
                // Block if any qty exceeds effective max
                (state.projectProductsDropdownState?.productIds?.any((id) {
                  final product = products.firstWhere((p) => p.id == id, orElse: () => Products(quantity: 0));
                  final recordQty = record.product?.firstWhere(
                        (x) => x.id == id,
                    orElse: () => Products(quantity: 0),
                  ).quantity ?? 0;
                  final maxQty = (product.quantity ?? 0) + recordQty;
                  final selectedQty = state.productQty?[id] ?? recordQty;
                  return selectedQty > maxQty;
                }) ?? false))
                ? null
                : () async {
              getCubit(context).setLoadingButtonStatus(true);

              final paymentValue = state.selectedPayment ?? record.paymentType;

              await getCubit(context).updateRecord(
                getCubit(context).createRequestData(
                  recordId: record.id!,
                  customerId: state.projectCustomersDropdownState?.customerId ?? record.customer!.id!,
                  employeeId: state.projectEmployeesDropdownState?.employeeIds ?? record.employee!.map((e) => e.id).toList(),
                  serviceId: state.projectServicesDropdownState?.serviceIds ?? record.service!.map((s) => s.id!).toList(),
                  amount: state.amount ?? record.amount!,
                  date: state.selectedDate ?? record.date!,
                  paymentType: paymentValue!.trim().toLowerCase(),
                  paymentStatus: paymentValue.trim().toLowerCase() == "pending"
                      ? "Pending"
                      : "Paid",
                  productList: state.projectProductsDropdownState?.productIds != null
                      ? state.projectProductsDropdownState!.productIds!.map((id) {
                    return ProductList(
                      productId: id,
                      qty: state.productQty?[id] ??
                          record.product
                              ?.firstWhere(
                                (p) => p.id == id,
                            orElse: () => Products(quantity: 1),
                          )
                              .quantity
                              ?.toInt() ??
                          1,
                    );
                  }).toList()
                      : record.product!.map((p) {
                    return ProductList(
                      productId: p.id!,
                      qty: p.quantity!.toInt(),
                    );
                  }).toList(),
                ),
              );

              getCubit(context).setLoadingButtonStatus(false);
              closePopup(context,
                  PopupData(status: BooleanStatus.success));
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
  ProjectUpdateRecordPopupContentCubit
  createCubitAndAssignToController(BuildContext context) {
    ProjectUpdateRecordPopupContentCubit cubit =
    ProjectUpdateRecordPopupContentCubit(context: context, amount: record.amount!, record: record);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}





