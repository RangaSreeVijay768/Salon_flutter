import 'package:basic/app/themes/app_colors.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_create_service_popup_data.dart';
import 'project_create_service_popup_content_controller.dart';
import 'project_create_service_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';

import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectCreateServicePopupContent
    extends BaseAlertPopupContent<ProjectCreateServicePopupContentController,
        ProjectCreateServicePopupContentCubit,
        ProjectCreateServicePopupContentState,
        ProjectCreateServicePopupData> {
  ProjectCreateServicePopupContent(
      {Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCreateServicePopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectCreateServicePopupContentCubit,
          ProjectCreateServicePopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Add New Service',
            submitButtonTitle: 'Create',
            body: Container(
              padding: edge_insets_16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Service Icon Preview
                  Container(
                    margin: edge_insets_b_20,
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.pink.shade50,
                            borderRadius: borderRadius.br_12,
                            border: Border.all(
                              color: Colors.pink.shade100,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.auto_awesome_outlined,
                            size: 30,
                            color: Colors.pink.shade500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Salon Service',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Service Name Field
                  Container(
                    margin: edge_insets_b_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Service Name',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'e.g., Haircut, Facial',
                            hintStyle: TextStyle(
                              color: AppColors.grey5
                            ),
                            border: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: borderRadius.br_8,
                              borderSide: BorderSide(color: Colors.pink.shade500),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.face_retouching_natural_outlined,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            // Handle service name input
                            getCubit(context).emitState(state.copyWith(serviceName: value));
                          },
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Enter the name of your salon service',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            onSubmit: (state.createServiceStatus == BooleanStatus.pending || state.loadingButton! || state.serviceName == null || state.serviceName!.trim().isEmpty)
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).createService(getCubit(context).createRequestData(name: state.serviceName!, price: 1));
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

  @override
  ProjectCreateServicePopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCreateServicePopupContentCubit cubit = ProjectCreateServicePopupContentCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}