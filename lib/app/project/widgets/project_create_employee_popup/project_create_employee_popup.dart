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
import 'project_create_employee_popup_content/project_create_employee_popup_content.dart';
import 'project_create_employee_popup_controller.dart';
import 'project_create_employee_popup_cubit.dart';
import 'project_create_employee_popup_data.dart';

import '/app/core/widgets/base_stateless_widget.dart';
import 'package:basic/app/core/modals/base_alert_popup/base_alert_popup.dart';

class ProjectCreateEmployeePopup
    extends BaseAlertPopupWidget<ProjectCreateEmployeePopupController,
        ProjectCreateEmployeePopupCubit,
        ProjectCreateEmployeePopupState,
        ProjectCreateEmployeePopupData> {
  ProjectCreateEmployeePopup(
      {Key? key, super.controller, super.onStateChanged, super.onPopupClosed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCreateEmployeePopupCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectCreateEmployeePopupCubit,
          ProjectCreateEmployeePopupState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return FloatingActionButton(
            onPressed: () {
              openPopup(context: context, cubit: getCubit(context));
            },
            backgroundColor: AppColors.rainbow2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.person_add_alt, color: AppColors.white, size: 28),
          );
        },
      ),
    );
  }

  @override
  ProjectCreateEmployeePopupCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCreateEmployeePopupCubit cubit = ProjectCreateEmployeePopupCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }

  @override
  Widget getPopupContentWidget({required BuildContext context}) {
    return ProjectCreateEmployeePopupContent();
  }
}
