import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/models/employees_models.dart';
import 'package:basic/app/project/widgets/project_create_employee_popup/project_create_employee_popup.dart';
import 'package:basic/app/project/widgets/project_delete_employee_popup/project_delete_employee_popup.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees_controller.dart';
import 'package:basic/app/project/widgets/project_update_employee_popup/project_update_employee_popup.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/input_styles.dart';
import 'package:basic/app/themes/loading_widget.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'projects_employees_screen_controller.dart';
import 'projects_employees_screen_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectsEmployeesScreen
    extends BaseStatelessWidget<ProjectsEmployeesScreenController,
        ProjectsEmployeesScreenCubit,
        ProjectsEmployeesScreenState> {
  ProjectsEmployeesScreen({Key? key, super.controller, super.onStateChanged})
      : super(key: key);
  ProjectGetAllEmployeesController projectGetAllEmployeesController = ProjectGetAllEmployeesController();

  Future<void> fetchRecords(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetAllEmployeesController.getChildCubit().getAllEmployees(
        projectGetAllEmployeesController.getChildCubit().createRequestData(),
      );
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectsEmployeesScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectsEmployeesScreenCubit,
          ProjectsEmployeesScreenState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Scaffold(
            backgroundColor: AppColors.white,
            appBar: AppBar(
              title: Text(
                "Salon Staff",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
              elevation: 0,
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.bgPrimary,
              actions: [
              ],
            ),
            body: SafeArea(child: Column(
              children: [
                // Search and Refresh Section
                Container(
                  margin: edge_insets_x_16,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: borderRadius.br_12,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.grey1.withOpacity(0.1),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: TextField(
                            decoration: InputStyles.formTemplateInput(hintText: "Search by Employee name"),
                            onChanged: (value) {
                              getCubit(context).emitState(state.copyWith(searchText: value));
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.bgPrimary,
                          borderRadius: borderRadius.br_12,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.bgPrimary.withOpacity(0.3),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () async {
                            await fetchRecords(context);
                          },
                          icon: Icon(
                            Icons.refresh,
                            color: AppColors.white,
                          ),
                          tooltip: 'Refresh',
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                    child: Container(
                      padding: edge_insets_16,
                      child: Column(
                        children: [
                          ProjectGetAllEmployees(
                            controller: projectGetAllEmployeesController,
                            onStateChanged: (projectGetAllEmployeesState){
                              getCubit(context).emitState(state.copyWith(projectGetAllEmployeesState: projectGetAllEmployeesState));
                            },
                          ),

                          state.projectGetAllEmployeesState?.getAllEmployeesResponse != null
                              ? state.projectGetAllEmployeesState!.getAllEmployeesResponse!.employees!.isNotEmpty
                              ? Expanded(
                              child: Container(
                                child: Column(
                                  children: [
                                    // Header Stats
                                    Container(
                                      width: double.infinity,
                                      padding: edge_insets_20,
                                      margin: edge_insets_b_16,
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: borderRadius.br_12,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.grey1.withOpacity(0.1),
                                            blurRadius: 8,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Team Members",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: AppColors.grey1,
                                                ),
                                              ),
                                              Text(
                                                state.projectGetAllEmployeesState!.getAllEmployeesResponse!.employees!.length.toString(),
                                                style: TextStyle(
                                                  fontSize: 28,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.bgPrimary,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                "Active staff",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: AppColors.grey1.withOpacity(0.7),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            padding: edge_insets_12,
                                            decoration: BoxDecoration(
                                              color: AppColors.bgPrimary.withOpacity(0.1),
                                              borderRadius: borderRadius.br_8,
                                            ),
                                            child: Icon(
                                              Icons.people_alt,
                                              color: AppColors.bgPrimary,
                                              size: 32,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Staff List
                                    Expanded(child: ListView.builder(
                                      itemCount: state.projectGetAllEmployeesState!.getAllEmployeesResponse!.employees!
                                          .where((employee) => state.searchText == null ||
                                          state.searchText!.isEmpty ||
                                          employee.name!.toLowerCase().contains(state.searchText!.toLowerCase()))
                                          .length,
                                      itemBuilder: (context, index) {
                                        final filteredEmployees = state.projectGetAllEmployeesState!.getAllEmployeesResponse!.employees!
                                            .where((employee) => state.searchText == null ||
                                            state.searchText!.isEmpty ||
                                            employee.name!.toLowerCase().contains(state.searchText!.toLowerCase()))
                                            .toList();
                                        final employee = filteredEmployees[index];
                                        return Container(
                                          margin: edge_insets_b_16,
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius: borderRadius.br_12,
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.grey1.withOpacity(0.05),
                                                blurRadius: 4,
                                                offset: Offset(0, 1),
                                              ),
                                            ],
                                          ),
                                          child: Material(
                                            color: Colors.transparent,
                                            child: InkWell(
                                              borderRadius: borderRadius.br_12,
                                              onTap: () {
                                                // Navigate to employee details
                                              },
                                              child: Padding(
                                                padding: edge_insets_16,
                                                child: Row(
                                                  children: [
                                                    // Avatar
                                                    Container(
                                                      width: 50,
                                                      height: 50,
                                                      decoration: BoxDecoration(
                                                        color: _getEmployeeColor(index),
                                                        borderRadius: borderRadius.br_20,
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          _getInitials(employee.name ?? "Staff"),
                                                          style: TextStyle(
                                                            color: AppColors.white,
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 16,
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    SizedBox(width: 16),

                                                    // Employee Info
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            employee.name ?? "Unnamed Staff",
                                                            style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.w600,
                                                              color: AppColors.bgPrimary,
                                                            ),
                                                          ),
                                                          SizedBox(height: 4),
                                                          Text(
                                                            employee.role!,
                                                            style: TextStyle(
                                                              fontSize: 14,
                                                              color: AppColors.grey1,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),

                                                    // Status Indicator
                                                    if(AuthenticationUtils.loggedUser!.user!.role != 0 || AuthenticationUtils.loggedUser!.user!.id == employee.createdBy!.id)
                                                      Column(
                                                        children: [
                                                          ProjectUpdateEmployeePopup(
                                                            employee: employee,
                                                            onPopupClosed: (popupData) async {
                                                              if(popupData.status == BooleanStatus.success){
                                                                await fetchRecords(context);
                                                              }
                                                            },
                                                          ),
                                                          SizedBox(height: 4),

                                                          // Delete IconButton
                                                          ProjectDeleteEmployeePopup(
                                                            employee: employee,
                                                            onPopupClosed: (popupData) async{
                                                              if(popupData.status == BooleanStatus.success){
                                                                await fetchRecords(context);
                                                              }
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    )),
                                  ],
                                ),
                              )
                          )
                              : Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.people_outline,
                                  size: 64,
                                  color: AppColors.grey1.withOpacity(0.5),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  "No staff members",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.grey1,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Add your salon team members to get started",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.grey1.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                          )
                              : Center(
                            child: LoadingWidget.loadingWidget(context),
                          ),
                          // Bottom spacing
                        ],
                      ),
                    ))
              ],
            )),
            floatingActionButton: state.projectGetAllEmployeesState?.getAllEmployeesResponse != null
                ? Container(
              margin: edge_insets_b_50,
              padding: edge_insets_x_16,
              child: ProjectCreateEmployeePopup(
                onPopupClosed: (popupData) async{
                  if(popupData.status == BooleanStatus.success){
                    await fetchRecords(context);
                  }
                },
              ),
            ) : SizedBox(),
          );
        },
      ),
    );
  }

  Color _getEmployeeColor(int index) {
    final colors = [
      Colors.pink.shade500,
      Colors.purple.shade500,
      Colors.teal.shade500,
      Colors.orange.shade500,
      Colors.blue.shade500,
      Colors.brown.shade500,
    ];
    return colors[index % colors.length];
  }

  String _getInitials(String name) {
    if (name.isEmpty) return "S";
    final parts = name.split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[parts.length - 1][0]}'.toUpperCase();
  }

  @override
  ProjectsEmployeesScreenCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectsEmployeesScreenCubit cubit = ProjectsEmployeesScreenCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}