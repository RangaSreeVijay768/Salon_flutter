import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/models/user_models.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_update_user_popup_data.dart';
import 'project_update_user_popup_content_controller.dart';
import 'project_update_user_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';

import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectUpdateUserPopupContent
    extends BaseAlertPopupContent<ProjectUpdateUserPopupContentController,
        ProjectUpdateUserPopupContentCubit,
        ProjectUpdateUserPopupContentState,
        ProjectUpdateUserPopupData> {
  Users user;
  ProjectUpdateUserPopupContent(
      {Key? key, super.controller, super.onStateChanged, required this.user})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateUserPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateUserPopupContentCubit,
          ProjectUpdateUserPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          final bool isSuperAdmin = AuthenticationUtils.loggedUser!.user!.role == 2;
          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Update User',
            submitButtonTitle: 'Update',
            body: Container(
              padding: edge_insets_16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // User Icon Preview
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
                            Icons.person_outlined,
                            size: 30,
                            color: Colors.blue.shade500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Update User Account',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Name Field
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Full Name',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          initialValue: user.name,
                          decoration: InputDecoration(
                            hintText: 'Enter Name',
                            hintStyle: TextStyle(
                                color: AppColors.grey5
                            ),
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.blue.shade500),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.person_outline,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(state.copyWith(userName: value));
                          },
                        ),
                      ],
                    ),
                  ),

                  // Email Field
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Email Address',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          initialValue: user.email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: 'e.g., email@example.com',
                            hintStyle: TextStyle(
                                color: AppColors.grey5
                            ),
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.blue.shade500),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(state.copyWith(userEmail: value));
                          },
                        ),
                      ],
                    ),
                  ),

                  // Password Field (Optional for update)
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New Password (Optional)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: 'Leave blank to keep current password',
                            hintStyle: TextStyle(
                                color: AppColors.grey5
                            ),
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.blue.shade500),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(state.copyWith(userPassword: value.isEmpty ? null : value));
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
                          'User Role',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 12),

                        // Role Grid - 3 options
                        GridView.count(
                          crossAxisCount: isSuperAdmin ? 3 : 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          childAspectRatio: isSuperAdmin ? 1.2 : 1.8,
                          children: [
                            // Super Admin Role
                            if(isSuperAdmin)
                            _buildRoleCard(
                              context: context,
                              value: 2,
                              title: 'Super Admin',
                              subtitle: 'Full system access',
                              icon: Icons.admin_panel_settings,
                              iconColor: Colors.purple.shade500,
                              isSelected: (state.userRole ?? user.role) == 2,
                              state: state,
                            ),

                            // Admin Role
                            _buildRoleCard(
                              context: context,
                              value: 1,
                              title: 'Admin',
                              subtitle: 'Administrative access',
                              icon: Icons.manage_accounts,
                              iconColor: Colors.blue.shade500,
                              isSelected: (state.userRole ?? user.role) == 1,
                              state: state,
                            ),

                            // Staff Role
                            _buildRoleCard(
                              context: context,
                              value: 0,
                              title: 'Staff',
                              subtitle: 'Standard user access',
                              icon: Icons.person_outline,
                              iconColor: Colors.green.shade500,
                              isSelected: (state.userRole ?? user.role) == 0,
                              state: state,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            onSubmit: (state.loadingButton! ||
                (state.userName ?? user.name) == null || (state.userName ?? user.name)!.trim().isEmpty ||
                (state.userEmail ?? user.email) == null || (state.userEmail ?? user.email)!.trim().isEmpty ||
                (state.userRole ?? user.role) == null)
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).updateUser(getCubit(context).createRequestData(
                id: user.id!,
                name: state.userName ?? user.name!,
                email: state.userEmail ?? user.email!,
                password: state.userPassword ?? user.password!, // Optional - can be null
                role: state.userRole ?? user.role!,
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

  Widget _buildRoleCard({
    required BuildContext context,
    required int value,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required bool isSelected,
    required ProjectUpdateUserPopupContentState state,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: borderRadius.br_12,
        onTap: () {
          getCubit(context).emitState(state.copyWith(userRole: value));
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue.shade50 : Colors.grey.shade50,
            borderRadius: borderRadius.br_12,
            border: Border.all(
              color: isSelected ? Colors.blue.shade300 : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: Colors.blue.shade100.withOpacity(0.3),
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Selection indicator
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.blue.shade600 : Colors.grey.shade400,
                      width: 2,
                    ),
                    color: isSelected ? Colors.blue.shade600 : Colors.transparent,
                  ),
                  child: isSelected
                      ? Icon(
                    Icons.check,
                    size: 10,
                    color: Colors.white,
                  )
                      : null,
                ),
                SizedBox(height: 6),
                // Title
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.blue.shade800 : Colors.grey.shade800,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  ProjectUpdateUserPopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUpdateUserPopupContentCubit cubit = ProjectUpdateUserPopupContentCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}