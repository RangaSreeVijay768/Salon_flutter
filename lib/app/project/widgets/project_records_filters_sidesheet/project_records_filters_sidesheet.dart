import 'package:basic/app/core/widgets/base_dropdown_widget.dart';
import 'package:basic/app/project/models/customers_models.dart';
import 'package:basic/app/project/models/employees_models.dart';
import 'package:basic/app/project/models/services_models.dart';
import 'package:basic/app/project/models/user_models.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:basic/app/themes/input_styles.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:collection/collection.dart';

import 'project_records_filters_sidesheet_controller.dart';
import 'project_records_filters_sidesheet_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectRecordsFiltersSidesheet
    extends BaseStatelessWidget<ProjectRecordsFiltersSidesheetController,
        ProjectRecordsFiltersSidesheetCubit,
        ProjectRecordsFiltersSidesheetState> {
  List<Customers> customers;
  List<Services> services;
  List<Employees> employees;
  List<Users> users;
  // String? initialCustomerId;
  // String? initialServiceId;
  // String? initialEmployeeId;
  // String? initialPaymentType;
  // DateTime? initialStartDate;
  // DateTime? initialEndDate;
  dynamic onSaved;
  ProjectRecordsFiltersSidesheet(
      {Key? key, super.controller, super.onStateChanged, required this.customers, required this.services, required this.employees, this.onSaved, required this.users})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectRecordsFiltersSidesheetCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectRecordsFiltersSidesheetCubit,
          ProjectRecordsFiltersSidesheetState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Container(
            margin: edge_insets_t_36,
            height: double.infinity,
            color: Colors.white,
            padding: edge_insets_16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Filters",
                      style: TextStyle(
                        fontSize: Fonts.fontSize18,
                        fontWeight: Fonts.f700,
                        color: AppColors.bgPrimary,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                Divider(height: 10),

                // Filter fields
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Text("By Customer",
                                    style: TextStyle(
                                      color: AppColors.bgPrimary,
                                      fontWeight: Fonts.f500,
                                      fontSize: Fonts.fontSize16,
                                    ),),
                                ),
                                SizedBox(height: 10,),
                                BaseDropdownWidget<Customers>(
                                  items: customers,
                                  // selectedItem: initialCustomerId != null
                                  //     ? customers.firstWhereOrNull(
                                  //         (customer) => customer.id == initialCustomerId
                                  // )
                                  //     : null,
                                  hintText: "Customer",
                                  width: double.infinity,
                                  showSearchBox: true,
                                  onChanged: (customer){
                                    getCubit(context).emitState(state.copyWith(customerId: customer?.id));
                                  },
                                  itemAsString: (Customers? customer) => customer?.name ?? '',
                                ),
                              ],
                            )),
                            SizedBox(width: 10,),
                            Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      child: Text("By Payment",
                                        style: TextStyle(
                                          color: AppColors.bgPrimary,
                                          fontWeight: Fonts.f500,
                                          fontSize: Fonts.fontSize16,
                                        ),),
                                    ),
                                    SizedBox(height: 10,),
                                    BaseDropdownWidget<String>(
                                      items: ["Cash", "Card", "UPI", "Pending"],
                                      hintText: "Select Payment Type",
                                      // selectedItem: initialPaymentType,
                                      width: double.infinity,
                                      showSearchBox: false,
                                      showLabelText: false,
                                      itemAsString: (item) => item,
                                      onChanged: (value) {
                                        getCubit(context).emitState(state.copyWith(paymentType: value));
                                      },
                                    ),
                                  ],
                                )
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Text("By Service",
                                    style: TextStyle(
                                      color: AppColors.bgPrimary,
                                      fontWeight: Fonts.f500,
                                      fontSize: Fonts.fontSize16,
                                    ),),
                                ),
                                SizedBox(height: 10,),
                                BaseDropdownWidget<Services>(
                                  items: services,
                                  // selectedItem: initialServiceId != null
                                  //     ? services.firstWhereOrNull(
                                  //         (service) => service.id == initialServiceId
                                  // )
                                  //     : null,
                                  hintText: "Service",
                                  width: double.infinity,
                                  showSearchBox: true,
                                  onChanged: (service){
                                    getCubit(context).emitState(state.copyWith(serviceId: service?.id));
                                  },
                                  itemAsString: (Services? service) => service?.name ?? '',
                                ),
                              ],
                            )),
                            SizedBox(width: 10,),
                            Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      child: Text("By Staff",
                                        style: TextStyle(
                                          color: AppColors.bgPrimary,
                                          fontWeight: Fonts.f500,
                                          fontSize: Fonts.fontSize16,
                                        ),),
                                    ),
                                    SizedBox(height: 10,),
                                    BaseDropdownWidget<Employees>(
                                      items: employees,
                                      // selectedItem: initialEmployeeId != null
                                      //     ? employees.firstWhereOrNull(
                                      //         (employee) => employee.id == initialEmployeeId
                                      // )
                                      //     : null,
                                      hintText: "Staff",
                                      width: double.infinity,
                                      showSearchBox: true,
                                      onChanged: (employee){
                                        getCubit(context).emitState(state.copyWith(employeeId: employee?.id));
                                      },
                                      itemAsString: (Employees? employee) => employee?.name ?? '',
                                    ),
                                  ],
                                )
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Divider(),
                        SizedBox(height: 20,),
                        Container(
                          child: Text("By Date Range",
                            style: TextStyle(
                              color: AppColors.bgPrimary,
                              fontWeight: Fonts.f500,
                              fontSize: Fonts.fontSize16,
                            ),),
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Expanded(child: TextField(
                              style: TextStyle(color: AppColors.bgPrimary, fontWeight: Fonts.f500),
                              controller: TextEditingController(
                                text: _formatDisplayDate(state.startDate),
                              ),
                              readOnly: true,
                              decoration: InputStyles.formTemplateInput(hintText: "From").copyWith(
                                labelText: "From",
                                prefixIcon: Icon(Icons.calendar_month),
                              ),
                              onTap: () async {
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: state.startDate ?? DateTime.now(),
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime.now(),
                                );
                                if (pickedDate != null) {
                                  getCubit(context).emitState(state.copyWith(startDate: pickedDate));
                                }
                              },
                            )),
                            SizedBox(width: 12),
                            Expanded(child: TextField(
                              style: TextStyle(color: AppColors.bgPrimary, fontWeight: Fonts.f500),
                              controller: TextEditingController(
                                text: _formatDisplayDate(state.endDate),
                              ),
                              readOnly: true,
                              decoration: InputStyles.formTemplateInput(hintText: "To").copyWith(
                                labelText: "To",
                                prefixIcon: Icon(Icons.calendar_month),
                              ),
                              onTap: () async {
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: state.endDate ?? DateTime.now(),
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime.now(),
                                );
                                if (pickedDate != null) {
                                  getCubit(context).emitState(state.copyWith(endDate: pickedDate));
                                }
                              },
                            )),
                          ],
                        ),
                        SizedBox(height: 20),
                        Divider(),
                        SizedBox(height: 24,),
                        Container(
                          child: Text("By Data Entry Operator",
                            style: TextStyle(
                              color: AppColors.bgPrimary,
                              fontWeight: Fonts.f500,
                              fontSize: Fonts.fontSize16,
                            ),),
                        ),
                        SizedBox(height: 5,),
                        BaseDropdownWidget<Users>(
                          items: users.where((user) => user.role != 2).toList(),
                          // selectedItem: initialCustomerId != null
                          //     ? customers.firstWhereOrNull(
                          //         (customer) => customer.id == initialCustomerId
                          // )
                          //     : null,
                          hintText: "Operator",
                          width: double.infinity,
                          showSearchBox: true,
                          onChanged: (user){
                            getCubit(context).emitState(state.copyWith(userId: user?.id));
                          },
                          itemAsString: (Users? user) => user?.name ?? '',
                        ),
                        SizedBox(height: 16,),
                      ],
                    ),
                  ),
                ),



                // Apply button
                Container(
                  margin: edge_insets_b_80,
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.bgPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setString('filter_customerId', state.customerId ?? '');
                      await prefs.setString('filter_serviceId', state.serviceId ?? '');
                      await prefs.setString('filter_employeeId', state.employeeId ?? '');
                      await prefs.setString('filter_userId', state.userId ?? '');
                      await prefs.setString('filter_paymentType', state.paymentType?.toLowerCase() ?? '');
                      await prefs.setString('filter_startDate', state.startDate?.toIso8601String() ?? '');
                      await prefs.setString('filter_endDate', state.endDate?.toIso8601String() ?? '');
                      Navigator.pop(context);
                      if (onSaved != null) {
                        await onSaved();
                      }
                    },
                    icon: Icon(Icons.filter_alt, color: Colors.white),
                    label: Text("Apply Filters", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }


  String _formatDisplayDate(DateTime? date) {
    if (date == null) return "";
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final selected = DateTime(date.year, date.month, date.day);

    if (selected == today) return "Today";
    if (selected == yesterday) return "Yesterday";
    return DateFormat('dd-MM-yyyy').format(date);
  }


  @override
  ProjectRecordsFiltersSidesheetCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectRecordsFiltersSidesheetCubit cubit = ProjectRecordsFiltersSidesheetCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
