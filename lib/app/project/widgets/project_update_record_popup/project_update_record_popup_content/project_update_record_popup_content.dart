import 'package:basic/app/project/models/records_models.dart';
import 'package:basic/app/project/models/customers_models.dart';
import 'package:basic/app/project/models/employees_models.dart';
import 'package:basic/app/project/models/services_models.dart';
import 'package:basic/app/project/widgets/project_customers_dropdown/project_customers_dropdown.dart';
import 'package:basic/app/project/widgets/project_employees_dropdown/project_employees_dropdown.dart';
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

  ProjectUpdateRecordPopupContent({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.record,
    required this.customers,
    required this.services,
    required this.employees,
  }) : super(key: key);

  final List<ButtonSegment<String>> paymentOptions = [
    ButtonSegment(value: "cash", label: Text("Cash")),
    ButtonSegment(value: "card", label: Text("Card")),
    ButtonSegment(value: "upi", label: Text("UPI")),
    ButtonSegment(value: "pending", label: Text("Pending")),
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
                          initialValue: record.amount!.toString(),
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
                                  .emitState(state.copyWith(amount: parsed!));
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
                              ?? record.paymentType!.trim().toLowerCase()
                        },
                        onSelectionChanged: (newSelection) {
                          getCubit(context).emitState(state.copyWith(
                              selectedPayment: newSelection.first));
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            onSubmit: (state.loadingButton! ||
                (state.amount == null) ||
                (state.selectedDate == null && record.date == null) ||
                (state.projectCustomersDropdownState?.customerId == null &&
                    record.customer == null) ||
                (state.projectEmployeesDropdownState?.employeeId == null &&
                    record.employee == null) ||
                (state.projectServicesDropdownState?.serviceId == null &&
                    record.service == null) ||
                ((state.selectedPayment == null || state.selectedPayment!.isEmpty) &&
                    (record.paymentType == null ||
                        record.paymentType!.isEmpty)))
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
    ProjectUpdateRecordPopupContentCubit(context: context, amount: record.amount!);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
