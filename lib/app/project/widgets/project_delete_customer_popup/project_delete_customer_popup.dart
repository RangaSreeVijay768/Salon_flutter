import 'package:basic/app/project/models/customers_models.dart';
import 'package:basic/app/project/models/records_models.dart';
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
import 'project_delete_customer_popup_content/project_delete_customer_popup_content.dart';
import 'project_delete_customer_popup_controller.dart';
import 'project_delete_customer_popup_cubit.dart';
import 'project_delete_customer_popup_data.dart';

import '/app/core/widgets/base_stateless_widget.dart';
import 'package:basic/app/core/modals/base_alert_popup/base_alert_popup.dart';

class ProjectDeleteCustomerPopup
    extends BaseAlertPopupWidget<ProjectDeleteCustomerPopupController,
        ProjectDeleteCustomerPopupCubit,
        ProjectDeleteCustomerPopupState,
        ProjectDeleteCustomerPopupData> {
  Customers customer;
  ProjectDeleteCustomerPopup(
      {Key? key, super.controller, super.onStateChanged, super.onPopupClosed, required this.customer})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectDeleteCustomerPopupCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectDeleteCustomerPopupCubit,
          ProjectDeleteCustomerPopupState>(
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
              color: AppColors.bgRed.withOpacity(0.1),
              borderRadius: borderRadius.br_100,
              border: Border.all(
                color: AppColors.bgRed.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: IconButton(
              padding: edge_insets_0,
              onPressed: () {
                openPopup(context: context, cubit: getCubit(context));
              },
              icon: Icon(
                Icons.delete_outline_rounded,
                color: AppColors.bgRed,
                size: 20,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  ProjectDeleteCustomerPopupCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectDeleteCustomerPopupCubit cubit = ProjectDeleteCustomerPopupCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }

  @override
  Widget getPopupContentWidget({required BuildContext context}) {
    return ProjectDeleteCustomerPopupContent(customer: customer,);
  }
}
