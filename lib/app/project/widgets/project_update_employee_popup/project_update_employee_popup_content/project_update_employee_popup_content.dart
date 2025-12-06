import 'package:basic/app/project/models/employees_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_update_employee_popup_data.dart';
import 'project_update_employee_popup_content_controller.dart';
import 'project_update_employee_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';

import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

import 'package:basic/app/themes/app_colors.dart';

class ProjectUpdateEmployeePopupContent
    extends BaseAlertPopupContent<ProjectUpdateEmployeePopupContentController,
        ProjectUpdateEmployeePopupContentCubit,
        ProjectUpdateEmployeePopupContentState,
        ProjectUpdateEmployeePopupData> {
  final Employees employee;

  ProjectUpdateEmployeePopupContent({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.employee,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateEmployeePopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateEmployeePopupContentCubit,
          ProjectUpdateEmployeePopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);

          // Initialize employee data when state is first loaded
          if (state.employeeName == null || state.selectedRole == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final employeeRole = employee.role ?? 'Staff';
              final isCustomRole = !['Staff', 'Manager', 'Receptionist', 'Data Entry Operator'].contains(employeeRole);

              getCubit(context).emitState(state.copyWith(
                employeeName: employee.name,
                selectedRole: isCustomRole ? 'other' : employeeRole,
                customRoleName: isCustomRole ? employeeRole : null,
              ));
            });
          }

          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Update Staff Member',
            submitButtonTitle: 'Update',
            body: Container(
              padding: edge_insets_16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Employee Icon Preview
                  Container(
                    margin: edge_insets_b_20,
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.indigo.shade50,
                            borderRadius: borderRadius.br_12,
                            border: Border.all(
                              color: Colors.indigo.shade100,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.person_outline,
                            size: 30,
                            color: Colors.indigo.shade600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Update Staff',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Employee Name Field
                  Container(
                    margin: edge_insets_b_20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Staff Name',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          initialValue: employee.name,
                          decoration: InputDecoration(
                            hintText: 'Enter staff member name',
                            hintStyle: TextStyle(
                                color: AppColors.grey6
                            ),
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.indigo.shade600),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.person_outline,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(state.copyWith(employeeName: value));
                          },
                        ),
                      ],
                    ),
                  ),

                  // Role Selection
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Role',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 12),

                        // Role Grid - 2x2 layout
                        GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          childAspectRatio: 1.7,
                          children: [
                            // Staff Role
                            _buildRoleCard(
                              context: context,
                              value: 'Staff',
                              title: 'Staff',
                              subtitle: 'Hair stylist, beautician, technician etc.',
                              icon: Icons.work_outline,
                              isSelected: state.selectedRole == 'Staff',
                              state: state,
                            ),

                            // Manager Role
                            _buildRoleCard(
                              context: context,
                              value: 'Manager',
                              title: 'Manager',
                              subtitle: 'Salon manager with administrative duties',
                              icon: Icons.manage_accounts_outlined,
                              isSelected: state.selectedRole == 'Manager',
                              state: state,
                            ),

                            // Receptionist Role
                            _buildRoleCard(
                              context: context,
                              value: 'Receptionist',
                              title: 'Receptionist',
                              subtitle: 'Front desk and customer service',
                              icon: Icons.desk_outlined,
                              isSelected: state.selectedRole == 'Receptionist',
                              state: state,
                            ),

                            // Data Entry Role
                            _buildRoleCard(
                              context: context,
                              value: 'Data Entry Operator',
                              title: 'Data Entry',
                              subtitle: 'Handles data input and records management',
                              icon: Icons.keyboard_outlined,
                              isSelected: state.selectedRole == 'Data Entry Operator',
                              state: state,
                            ),
                          ],
                        ),

                        // Other Role Option with integrated input
                        SizedBox(height: 12),
                        _buildOtherRoleCard(
                          context: context,
                          isSelected: state.selectedRole == 'other',
                          customRoleName: state.customRoleName,
                          state: state,
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
            onSubmit: (state.updateEmployeeStatus == BooleanStatus.pending ||
                state.loadingButton! ||
                state.employeeName == null ||
                state.employeeName!.trim().isEmpty ||
                state.selectedRole == null ||
                state.selectedRole!.trim().isEmpty ||
                (state.selectedRole == 'other' && (state.customRoleName == null || state.customRoleName!.trim().isEmpty)))
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              String role = state.selectedRole == 'other' ? state.customRoleName! : state.selectedRole!;
              await getCubit(context).updateEmployee(
                getCubit(context).createRequestData(
                  id: employee.id!,
                  name: state.employeeName!,
                  role: role,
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

  Widget _buildRoleCard({
    required BuildContext context,
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
    required ProjectUpdateEmployeePopupContentState state,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: borderRadius.br_12,
        onTap: () {
          getCubit(context).emitState(state.copyWith(selectedRole: value));
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.indigo.shade50 : Colors.grey.shade50,
            borderRadius: borderRadius.br_12,
            border: Border.all(
              color: isSelected ? Colors.indigo.shade300 : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: Colors.indigo.shade100.withOpacity(0.3),
                blurRadius: 8,
                offset: Offset(0, 2),
              )
            ] : [
              BoxShadow(
                color: Colors.grey.shade100.withOpacity(0.5),
                blurRadius: 4,
                offset: Offset(0, 1),
              )
            ],
          ),
          child: Padding(
            padding: edge_insets_16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.indigo.shade800 : Colors.grey.shade800,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(width: 8),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? Colors.indigo.shade600 : Colors.grey.shade400,
                          width: 2,
                        ),
                        color: isSelected ? Colors.indigo.shade600 : Colors.transparent,
                      ),
                      child: isSelected
                          ? Icon(
                        Icons.check,
                        size: 12,
                        color: Colors.white,
                      )
                          : null,
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: isSelected ? Colors.indigo.shade600 : Colors.grey.shade600,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOtherRoleCard({
    required BuildContext context,
    required bool isSelected,
    required String? customRoleName,
    required ProjectUpdateEmployeePopupContentState state,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: borderRadius.br_12,
        onTap: () {
          getCubit(context).emitState(state.copyWith(selectedRole: 'other'));
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.indigo.shade50 : Colors.grey.shade50,
            borderRadius: borderRadius.br_12,
            border: Border.all(
              color: isSelected ? Colors.indigo.shade300 : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.indigo.shade100.withOpacity(0.3),
                blurRadius: 8,
                offset: Offset(0, 2),
              )
            ]
                : [
              BoxShadow(
                color: Colors.grey.shade100.withOpacity(0.5),
                blurRadius: 4,
                offset: Offset(0, 1),
              )
            ],
          ),
          child: Padding(
            padding: edge_insets_16,
            child: Row(
              children: [
                // Radio button and label
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? Colors.indigo.shade600
                                : Colors.grey.shade400,
                            width: 2,
                          ),
                          color: isSelected
                              ? Colors.indigo.shade600
                              : Colors.transparent,
                        ),
                        child: isSelected
                            ? Icon(
                          Icons.check,
                          size: 12,
                          color: Colors.white,
                        )
                            : null,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Other',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.indigo.shade800
                                    : Colors.grey.shade800,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Specify a custom role',
                              style: TextStyle(
                                fontSize: 11,
                                color: isSelected
                                    ? Colors.indigo.shade600
                                    : Colors.grey.shade600,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Input field (shown only when selected)
                if (isSelected) ...[
                  SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: TextEditingController(text: customRoleName ?? ''),
                      decoration: InputDecoration(
                        hintText: 'Enter custom role',
                        fillColor: Colors.white,
                        filled: true,
                        hintStyle: TextStyle(
                          fontSize: 12,
                          color: AppColors.grey6,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: borderRadius.br_8,
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: borderRadius.br_8,
                          borderSide: BorderSide(color: Colors.indigo.shade600),
                        ),
                        contentPadding: edge_insets_12,
                        isDense: true,
                      ),
                      onChanged: (value) {
                        getCubit(context)
                            .emitState(state.copyWith(customRoleName: value));
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  ProjectUpdateEmployeePopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUpdateEmployeePopupContentCubit cubit = ProjectUpdateEmployeePopupContentCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}