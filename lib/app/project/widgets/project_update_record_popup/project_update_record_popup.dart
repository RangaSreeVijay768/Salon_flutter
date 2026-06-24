import 'package:basic/app/project/models/customers_models.dart';
import 'package:basic/app/project/models/employees_models.dart';
import 'package:basic/app/project/models/products_models.dart';
import 'package:basic/app/project/models/records_models.dart';
import 'package:basic/app/project/models/services_models.dart';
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
import 'project_update_record_popup_content/project_update_record_popup_content.dart';
import 'project_update_record_popup_controller.dart';
import 'project_update_record_popup_cubit.dart';
import 'project_update_record_popup_data.dart';

import '/app/core/widgets/base_stateless_widget.dart';
import 'package:basic/app/core/modals/base_alert_popup/base_alert_popup.dart';

class ProjectUpdateRecordPopup
    extends BaseAlertPopupWidget<ProjectUpdateRecordPopupController,
        ProjectUpdateRecordPopupCubit,
        ProjectUpdateRecordPopupState,
        ProjectUpdateRecordPopupData> {
  Records record;
  List<Customers> customers;
  List<Services> services;
  List<Employees> employees;
  List<Products> products;
  ProjectUpdateRecordPopup(
      {super.key, super.controller, super.onStateChanged, super.onPopupClosed, required this.record,
        required this.customers,
        required this.services,
        required this.employees,
        required this.products
      });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateRecordPopupCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateRecordPopupCubit,
          ProjectUpdateRecordPopupState>(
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
  ProjectUpdateRecordPopupCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUpdateRecordPopupCubit cubit = ProjectUpdateRecordPopupCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }

  @override
  Widget getPopupContentWidget({required BuildContext context}) {
    return ProjectUpdateRecordPopupContent(record: record, customers: customers, employees: employees, services: services, products: products,);
  }
}
