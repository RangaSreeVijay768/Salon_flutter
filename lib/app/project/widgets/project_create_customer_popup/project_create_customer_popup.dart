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
import 'project_create_customer_popup_content/project_create_customer_popup_content.dart';
import 'project_create_customer_popup_controller.dart';
import 'project_create_customer_popup_cubit.dart';
import 'project_create_customer_popup_data.dart';

import '/app/core/widgets/base_stateless_widget.dart';
import 'package:basic/app/core/modals/base_alert_popup/base_alert_popup.dart';

class ProjectCreateCustomerPopup
    extends BaseAlertPopupWidget<ProjectCreateCustomerPopupController,
        ProjectCreateCustomerPopupCubit,
        ProjectCreateCustomerPopupState,
        ProjectCreateCustomerPopupData> {
  ProjectCreateCustomerPopup(
      {Key? key, super.controller, super.onStateChanged, super.onPopupClosed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCreateCustomerPopupCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectCreateCustomerPopupCubit,
          ProjectCreateCustomerPopupState>(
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
            child: Icon(Icons.person_add_alt_1, color: AppColors.white, size: 26),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
          );          },
      ),
    );
  }

  @override
  ProjectCreateCustomerPopupCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCreateCustomerPopupCubit cubit = ProjectCreateCustomerPopupCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }

  @override
  Widget getPopupContentWidget({required BuildContext context}) {
    return ProjectCreateCustomerPopupContent();
  }
}
