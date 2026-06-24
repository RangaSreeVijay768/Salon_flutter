import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/models/user_models.dart';
import 'package:basic/app/project/widgets/project_create_user_popup/project_create_user_popup.dart';
import 'package:basic/app/project/widgets/project_delete_user_popup/project_delete_user_popup.dart';
import 'package:basic/app/project/widgets/project_get_all_users/project_get_all_users.dart';
import 'package:basic/app/project/widgets/project_get_all_users/project_get_all_users_controller.dart';
import 'package:basic/app/project/widgets/project_update_user_popup/project_update_user_popup.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/loading_widget.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:collection/collection.dart';

import 'project_users_screen_controller.dart';
import 'project_users_screen_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectUsersScreen
    extends BaseStatelessWidget<ProjectUsersScreenController,
        ProjectUsersScreenCubit,
        ProjectUsersScreenState> {
  ProjectUsersScreen({Key? key, super.controller, super.onStateChanged})
      : super(key: key);
  ProjectGetAllUsersController projectGetAllUsersController = ProjectGetAllUsersController();

  Future<void> fetchUsers(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetAllUsersController.getChildCubit().getAllUsers(
        projectGetAllUsersController.getChildCubit().createRequestData(),
      );
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUsersScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectUsersScreenCubit, ProjectUsersScreenState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          final bool isSuperAdmin = AuthenticationUtils.loggedUser!.user!.role == 2;
          return DefaultTabController(
            length: isSuperAdmin ? 3 : 2,
            child: Scaffold(
              backgroundColor: AppColors.white,
              appBar: AppBar(
                title: Text(
                  "All Users",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),
                centerTitle: true,
                elevation: 0,
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.bgPrimary,
                bottom: TabBar(
                  indicatorColor: AppColors.bgPrimary,
                  labelColor: AppColors.bgPrimary,
                  unselectedLabelColor: AppColors.grey1,
                  tabs: [
                    if(isSuperAdmin)
                    Tab(text: "Super Admin"),
                    Tab(text: "Admin"),
                    Tab(text: "Staff"),
                  ],
                ),
              ),
              body: SafeArea(child: Container(
                padding: edge_insets_16,
                child: Column(
                  children: [
                    ProjectGetAllUsers(
                      controller: projectGetAllUsersController,
                      onStateChanged: (projectGetAllUsersState){
                        getCubit(context).emitState(state.copyWith(projectGetAllUsersState: projectGetAllUsersState));
                      },
                    ),

                    state.projectGetAllUsersState?.getAllUsersResponse != null
                        ? state.projectGetAllUsersState!.getAllUsersResponse!.users!.isNotEmpty
                        ? Expanded(
                      child: TabBarView(
                        children: [
                          // Super Admin Tab (Role 2)
                          if(isSuperAdmin)
                            _buildUserList(_sortUsersWithCurrentFirst(_filterUsersByRole(state.projectGetAllUsersState!.getAllUsersResponse!.users!, "2"))),

                          // Admin Tab (Role 1)
                          _buildUserList(_sortUsersWithCurrentFirst(_filterUsersByRole(state.projectGetAllUsersState!.getAllUsersResponse!.users!, "1"))),

                          // Staff Tab (Role 0)
                          _buildUserList(_sortUsersWithCurrentFirst(_filterUsersByRole(state.projectGetAllUsersState!.getAllUsersResponse!.users!, "0"))),
                        ],
                      ),
                    )
                        : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.person_outline,
                            size: 64,
                            color: AppColors.grey1.withOpacity(0.5),
                          ),
                          SizedBox(height: 16),
                          Text(
                            "No users found",
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.grey1,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "There are no users to display",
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
                  ],
                ),
              )),
              floatingActionButton: state.projectGetAllUsersState?.getAllUsersResponse != null
                  ? ProjectCreateUserPopup(
                onPopupClosed: (popupData) async{
                  if(popupData.status == BooleanStatus.success){
                    await fetchUsers(context);
                  }
                },
              )
                  : SizedBox(),
            ),
          );
        },
      ),
    );
  }

  List<dynamic> _filterUsersByRole(List<dynamic> users, String role) {
    return users.where((user) => user.role.toString() == role).toList();
  }

  List<dynamic> _sortUsersWithCurrentFirst(List<dynamic> users) {
    if (users.isEmpty) return users;

    final currentUserId = AuthenticationUtils.loggedUser?.user?.id;
    if (currentUserId == null) return users;

    // Find current user and move to front
    final Users? currentUser = users.firstWhereOrNull(
          (user) => user.id == currentUserId,
    );

    if (currentUser != null) {
      // Remove current user from the list
      final filteredUsers = users.where((user) => user.id != currentUserId).toList();
      // Add current user at the beginning
      return [currentUser, ...filteredUsers];
    }

    return users;
  }

  Widget _buildUserList(List<dynamic> users) {
    return users.isNotEmpty
        ? Column(
      children: [
        // Header Stats for this tab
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
                    "Total ${_getRoleText(users.isNotEmpty ? users.first.role.toString() : "0")}s",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.grey1,
                    ),
                  ),
                  Text(
                    users.length.toString(),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: AppColors.bgPrimary,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Registered ${_getRoleText(users.isNotEmpty ? users.first.role.toString() : "0").toLowerCase()}s",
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
                  Icons.supervised_user_circle,
                  color: AppColors.bgPrimary,
                  size: 32,
                ),
              ),
            ],
          ),
        ),

        // Users List
        Expanded(
          child: ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              final isCurrentUser = user.id == AuthenticationUtils.loggedUser!.user!.id;

              return Container(
                margin: edge_insets_b_16,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: borderRadius.br_12,
                  border: isCurrentUser
                      ? Border.all(color: AppColors.bgPrimary.withOpacity(0.3), width: 2)
                      : null,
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
                      // Navigate to user details
                    },
                    child: Padding(
                      padding: edge_insets_16,
                      child: Row(
                        children: [
                          // Avatar with current user indicator
                          Stack(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: _getUserColor(index),
                                  borderRadius: borderRadius.br_20,
                                ),
                                child: Center(
                                  child: Text(
                                    _getInitials(user.name ?? "User"),
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                              if (isCurrentUser)
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: AppColors.bgPrimary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.star,
                                      color: AppColors.white,
                                      size: 12,
                                    ),
                                  ),
                                ),
                            ],
                          ),

                          SizedBox(width: 16),

                          // User Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      user.name ?? "Unnamed User",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.bgPrimary,
                                      ),
                                    ),
                                    if (isCurrentUser)
                                      Padding(
                                        padding: EdgeInsets.only(left: 8),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: AppColors.bgPrimary.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            "You",
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: AppColors.bgPrimary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(height: 4),
                                Text(
                                  user.email ?? "No email",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.grey1,
                                  ),
                                ),
                                // SizedBox(height: 4,),
                                // Text(
                                //   "password: ${user.password}",
                                //   style: TextStyle(
                                //     fontSize: 14,
                                //     color: AppColors.grey1,
                                //   ),
                                // ),
                                // SizedBox(height: 2),
                                // Text(
                                //   "Role: ${_getRoleText(user.role.toString())}",
                                //   style: TextStyle(
                                //     fontSize: 12,
                                //     color: AppColors.grey1.withOpacity(0.7),
                                //   ),
                                // ),
                              ],
                            ),
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ProjectUpdateUserPopup(
                                  user: user,
                                onPopupClosed: (popupData) async{
                                  if(popupData.status == BooleanStatus.success){
                                    await fetchUsers(context);
                                  }
                                },
                              ),
                              SizedBox(height: 4,),
                              if(!isCurrentUser)
                              ProjectDeleteUserPopup(
                                  user: user,
                                onPopupClosed: (popupData) async{
                                  if(popupData.status == BooleanStatus.success){
                                    await fetchUsers(context);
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
          ),
        ),
      ],
    )
        : Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_outline,
            size: 64,
            color: AppColors.grey1.withOpacity(0.5),
          ),
          SizedBox(height: 16),
          Text(
            "No ${_getRoleTextFromTabIndex(_getCurrentTabIndex(users))}s found",
            style: TextStyle(
              fontSize: 16,
              color: AppColors.grey1,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "There are no ${_getRoleTextFromTabIndex(_getCurrentTabIndex(users)).toLowerCase()}s to display",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.grey1.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  int _getCurrentTabIndex(List<dynamic> users) {
    if (users.isNotEmpty) {
      switch (users.first.role.toString()) {
        case "2": return 0;
        case "1": return 1;
        case "0": return 2;
      }
    }
    return 0;
  }

  String _getRoleTextFromTabIndex(int tabIndex) {
    switch (tabIndex) {
      case 0: return "Super Admin";
      case 1: return "Admin";
      case 2: return "Staff";
      default: return "User";
    }
  }

  Color _getUserColor(int index) {
    final colors = [
      Colors.blue.shade500,
      Colors.green.shade500,
      Colors.purple.shade500,
      Colors.orange.shade500,
      Colors.red.shade500,
      Colors.teal.shade500,
    ];
    return colors[index % colors.length];
  }

  String _getInitials(String name) {
    if (name.isEmpty) return "U";
    final parts = name.split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[parts.length - 1][0]}'.toUpperCase();
  }

  String _getRoleText(String? role) {
    if (role == null) return "Unknown";
    switch (role.toLowerCase()) {
      case '1': return "Administrator";
      case '0': return "Standard User";
      case '2': return "Super Admin";
      default: return role;
    }
  }

  @override
  ProjectUsersScreenCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUsersScreenCubit cubit = ProjectUsersScreenCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}