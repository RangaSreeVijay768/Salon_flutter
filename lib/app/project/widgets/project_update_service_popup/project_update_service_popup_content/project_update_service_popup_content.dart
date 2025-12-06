import 'package:basic/app/project/models/services_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';
import '../project_update_service_popup_data.dart';
import 'project_update_service_popup_content_controller.dart';
import 'project_update_service_popup_content_cubit.dart';
import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';
import 'package:basic/app/themes/app_colors.dart';

import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectUpdateServicePopupContent
    extends BaseAlertPopupContent<ProjectUpdateServicePopupContentController,
        ProjectUpdateServicePopupContentCubit,
        ProjectUpdateServicePopupContentState,
        ProjectUpdateServicePopupData> {
  final Services service;

  ProjectUpdateServicePopupContent({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.service,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectUpdateServicePopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectUpdateServicePopupContentCubit,
          ProjectUpdateServicePopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);

          // Initialize service data when state is first loaded
          if (state.serviceName == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              getCubit(context).emitState(state.copyWith(
                serviceName: service.name,
                servicePrice: service.price ?? 0,
              ));
            });
          }

          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Update Service',
            submitButtonTitle: 'Update',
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
                            color: Colors.blue.shade50,
                            borderRadius: borderRadius.br_12,
                            border: Border.all(
                              color: Colors.blue.shade100,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.auto_awesome_outlined,
                            size: 30,
                            color: Colors.blue.shade500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Update Service',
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
                        TextFormField(
                          initialValue: service.name,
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
                              borderSide: BorderSide(color: Colors.blue.shade500),
                            ),
                            contentPadding: edge_insets_12,
                            prefixIcon: Icon(
                              Icons.face_retouching_natural_outlined,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                          onChanged: (value) {
                            getCubit(context).emitState(state.copyWith(serviceName: value));
                          },
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Update the name of your salon service',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // // Service Price Field
                  // Container(
                  //   margin: edge_insets_b_16,
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text(
                  //         'Service Price',
                  //         style: TextStyle(
                  //           fontSize: 14,
                  //           fontWeight: FontWeight.w500,
                  //           color: Colors.grey.shade700,
                  //         ),
                  //       ),
                  //       SizedBox(height: 8),
                  //       TextField(
                  //         controller: TextEditingController(
                  //             text: state.servicePrice != null
                  //                 ? state.servicePrice!.toStringAsFixed(2)
                  //                 : (service.price?.toStringAsFixed(2) ?? '0.00')
                  //         ),
                  //         keyboardType: TextInputType.numberWithOptions(decimal: true),
                  //         decoration: InputDecoration(
                  //           hintText: '0.00',
                  //           hintStyle: TextStyle(
                  //               color: AppColors.grey5
                  //           ),
                  //           border: OutlineInputBorder(
                  //             borderRadius: borderRadius.br_8,
                  //             borderSide: BorderSide(color: Colors.grey.shade300),
                  //           ),
                  //           focusedBorder: OutlineInputBorder(
                  //             borderRadius: borderRadius.br_8,
                  //             borderSide: BorderSide(color: Colors.blue.shade500),
                  //           ),
                  //           contentPadding: edge_insets_12,
                  //           prefixIcon: Icon(
                  //             Icons.attach_money_outlined,
                  //             color: Colors.grey.shade500,
                  //             size: 20,
                  //           ),
                  //         ),
                  //         onChanged: (value) {
                  //           final price = int.tryParse(value) ?? 0;
                  //           getCubit(context).emitState(state.copyWith(servicePrice: price));
                  //         },
                  //       ),
                  //       SizedBox(height: 4),
                  //       Text(
                  //         'Update the price of your salon service',
                  //         style: TextStyle(
                  //           fontSize: 12,
                  //           color: Colors.grey.shade500,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),

                ],
              ),
            ),
            onSubmit: (state.updateServiceStatus == BooleanStatus.pending ||
                state.loadingButton! ||
                state.serviceName == null ||
                state.serviceName!.trim().isEmpty ||
                state.servicePrice == null ||
                state.servicePrice! <= 0)
                ? null
                : () async {
              await getCubit(context).setLoadingButtonStatus(true);
              await getCubit(context).updateService(
                getCubit(context).createRequestData(
                  serviceId: service.id!,
                  name: state.serviceName!,
                  price: state.servicePrice!,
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

  @override
  ProjectUpdateServicePopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectUpdateServicePopupContentCubit cubit = ProjectUpdateServicePopupContentCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}