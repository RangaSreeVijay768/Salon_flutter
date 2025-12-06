import 'package:basic/app/project/models/employees_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';
import '/app/themes/borders.dart';
import '/app/themes/app_colors.dart';
import '/app/themes/edge_insets.dart';
import '/app/themes/shadows.dart';
import 'package:go_router/go_router.dart';
import '/app/core/modals/base_modal/base_modal_widget.dart';
import 'project_update_employee_popup_content/project_update_employee_popup_content.dart';
import 'project_update_employee_popup_controller.dart';
import 'project_update_employee_popup_cubit.dart';
import 'project_update_employee_popup_data.dart';

import '/app/core/widgets/base_stateless_widget.dart';
import 'package:basic/app/core/modals/base_alert_popup/base_alert_popup.dart';

class ProjectUpdateEmployeePopup
    extends BaseAlertPopupWidget<ProjectUpdateEmployeePopupController,
        ProjectUpdateEmployeePopupCubit,
        ProjectUpdateEmployeePopupState,
        ProjectUpdateEmployeePopupData> {
  Employees employee;
  ProjectUpdateEmployeePopup(
      {Key? key, super.controller, super.onStateChanged, super.onPopupClosed, required this.employee})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateEmployeePopupCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateEmployeePopupCubit,
          ProjectUpdateEmployeePopupState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: AppColors.bgPrimary01,
              borderRadius: borderRadius.br_100,
              border: Border.all(
                color: AppColors.bgPrimary2.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: IconButton(
                padding: edge_insets_0,
                onPressed: () {
                  openPopup(context: context, cubit: getCubit(context));
                },
                icon: Icon(Icons.edit, color: AppColors.bgPrimary2, size: 23,)
            ),
          );
        },
      ),
    );
  }

  @override
  ProjectUpdateEmployeePopupCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUpdateEmployeePopupCubit cubit = ProjectUpdateEmployeePopupCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }

  @override
  Widget getPopupContentWidget({required BuildContext context}) {
    return ProjectUpdateEmployeePopupContent(employee: employee);
  }
}
