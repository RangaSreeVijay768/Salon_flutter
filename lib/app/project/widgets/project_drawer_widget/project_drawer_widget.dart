import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/screens/project_users_screen/project_users_screen.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_drawer_widget_controller.dart';
import 'project_drawer_widget_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectDrawerWidget
    extends BaseStatelessWidget<ProjectDrawerWidgetController,
        ProjectDrawerWidgetCubit,
        ProjectDrawerWidgetState> {
  ProjectDrawerWidget({Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectDrawerWidgetCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectDrawerWidgetCubit, ProjectDrawerWidgetState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          final largeScreen = MediaQuery.sizeOf(context).width > 600;
          final landScape = MediaQuery.of(context).orientation == Orientation.landscape;
          return Drawer(
            shape: const RoundedRectangleBorder(),
            width: largeScreen
                ? 300
                : MediaQuery.sizeOf(context).width * 0.9,
            child: SingleChildScrollView(
              child: Container(
                height: landScape? null : MediaQuery.sizeOf(context).height,
                margin: edge_insets_x_16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: edge_insets_t_16,
                          margin: edge_insets_y_16,
                          child: IconButton(
                            style: IconButton.styleFrom(),
                            onPressed: () {
                              context.pop();
                            },
                            icon: Icon(
                              Icons.arrow_back,
                              color: AppColors.bgPrimary,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        Container(
                          padding: edge_insets_20,
                          decoration: BoxDecoration(
                              color: AppColors.bgPrimary,
                              borderRadius: borderRadius.br_10
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(),
                              Text(AuthenticationUtils.loggedUser!.user!.name.toString(), style: TextStyle(
                                  fontSize: Fonts.fontSize18,
                                  fontWeight: Fonts.f700,
                                  color: AppColors.white
                              ),),
                              SizedBox(height: 8,),
                              Text(AuthenticationUtils.loggedUser!.user!.email.toString(), style: TextStyle(
                                  fontSize: Fonts.fontSize14,
                                  fontWeight: Fonts.f400,
                                  color: AppColors.white
                              ),),
                            ],
                          ),
                        ),
                        SizedBox(height: 40,),
                        Container(
                          child: Text("Account", style: TextStyle(
                              fontWeight: Fonts.f700,
                              fontSize: Fonts.fontSize18
                          ),),
                        ),
                        Container(
                          margin: edge_insets_t_12,
                          child: TextButton(
                              style: TextButton.styleFrom(
                                  padding: edge_insets_8,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: borderRadius.br_5
                                  )
                              ),
                              onPressed: (){},
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(Icons.business),
                                  SizedBox(width: 16,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("RV Academy & Salon", style: TextStyle(
                                          fontWeight: Fonts.f500,
                                          fontSize: Fonts.fontSize16
                                      ),),
                                      Text(AuthenticationUtils.loggedUser!.user!.role == 1 ? "Admin" : "Staff",
                                        style: TextStyle(
                                          fontSize: Fonts.fontSize12
                                      ),)
                                    ],
                                  ),
                                ],
                              )
                          ),
                        ),
                        if(AuthenticationUtils.loggedUser!.user!.role != 0)
                        Container(
                          margin: edge_insets_t_12,
                          child: TextButton(
                              style: TextButton.styleFrom(
                                  padding: edge_insets_8,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: borderRadius.br_5
                                  )
                              ),
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context) => ProjectUsersScreen()));
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(Icons.people_alt_outlined),
                                  SizedBox(width: 16,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("All Users", style: TextStyle(
                                          fontWeight: Fonts.f500,
                                          fontSize: Fonts.fontSize16
                                      ),),
                                      Text(AuthenticationUtils.loggedUser!.user!.role == 1 ? "Admin" : "Staff",
                                        style: TextStyle(
                                            fontSize: Fonts.fontSize12
                                        ),)
                                    ],
                                  ),
                                ],
                              )
                          ),
                        ),
                        Container(
                          margin: edge_insets_t_48,
                          child: TextButton(
                              style: TextButton.styleFrom(
                                  padding: edge_insets_8,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: borderRadius.br_5
                                  )
                              ),
                              onPressed: (){
                                getCubit(context).logout();
                                context.go("/welcome");
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(Icons.logout),
                                  SizedBox(width: 16,),
                                  Expanded(child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Logout", style: TextStyle(
                                          fontWeight: Fonts.f500,
                                          fontSize: Fonts.fontSize16
                                      ),),
                                      Text(AuthenticationUtils.loggedUser!.user!.email.toString(), style: TextStyle(
                                          fontSize: Fonts.fontSize12
                                      ))
                                    ],
                                  )),
                                  Icon(Icons.chevron_right, size: 25,)
                                ],
                              )
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: edge_insets_b_24,
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("RV Academy & Salon", style: TextStyle(
                              fontSize: Fonts.fontSize20,
                              fontWeight: Fonts.f700,
                              color: AppColors.bgPrimary
                          ),),
                          Text("v 1.0.0", style: TextStyle(
                            fontSize: Fonts.fontSize16,
                            fontWeight: Fonts.f500,
                          ),)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  ProjectDrawerWidgetCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectDrawerWidgetCubit cubit = ProjectDrawerWidgetCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
