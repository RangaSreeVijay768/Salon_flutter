import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/models/services_models.dart';
import 'package:basic/app/project/widgets/project_create_service_popup/project_create_service_popup.dart';
import 'package:basic/app/project/widgets/project_delete_service_popup/project_delete_service_popup.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services_controller.dart';
import 'package:basic/app/project/widgets/project_update_service_popup/project_update_service_popup.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/input_styles.dart';
import 'package:basic/app/themes/loading_widget.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_services_screen_controller.dart';
import 'project_services_screen_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectServicesScreen
    extends BaseStatelessWidget<ProjectServicesScreenController,
        ProjectServicesScreenCubit,
        ProjectServicesScreenState> {
  ProjectServicesScreen({Key? key, super.controller, super.onStateChanged})
      : super(key: key);
  ProjectGetAllServicesController projectGetAllServicesController = ProjectGetAllServicesController();

  Future<void> fetchRecords(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetAllServicesController.getChildCubit().getAllServices(
        projectGetAllServicesController.getChildCubit().createRequestData(),
      );
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectServicesScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectServicesScreenCubit,
          ProjectServicesScreenState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Scaffold(
            backgroundColor: AppColors.white,
            appBar: AppBar(
              title: Text(
                "Salon Services",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
              elevation: 0,
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.bgPrimary,
            ),
            body: SafeArea(child: Column(
              children: [
                // Search and Refresh Section
                Container(
                  margin: edge_insets_x_16,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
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
                          child: TextField(
                            decoration: InputStyles.formTemplateInput(hintText: 'Search services by name...'),
                            onChanged: (value) {
                              getCubit(context).emitState(state.copyWith(searchText: value));
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.bgPrimary,
                          borderRadius: borderRadius.br_12,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.bgPrimary.withOpacity(0.3),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () async {
                            await fetchRecords(context);
                          },
                          icon: Icon(
                            Icons.refresh,
                            color: AppColors.white,
                          ),
                          tooltip: 'Refresh',
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(child: Container(
                  padding: edge_insets_16,
                  child: Column(
                    children: [
                      ProjectGetAllServices(
                        controller: projectGetAllServicesController,
                        onStateChanged: (projectGetAllServicesState){
                          getCubit(context).emitState(state.copyWith(projectGetAllServicesState: projectGetAllServicesState));
                        },
                      ),

                      state.projectGetAllServicesState?.getAllServicesResponse != null
                          ? state.projectGetAllServicesState!.getAllServicesResponse!.services!.isNotEmpty
                          ? Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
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
                                            "Total Services",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: AppColors.grey1,
                                            ),
                                          ),
                                          Text(
                                            state.projectGetAllServicesState!.getAllServicesResponse!.services!.length.toString(),
                                            style: TextStyle(
                                              fontSize: 28,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.bgPrimary,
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
                                          Icons.auto_awesome_outlined,
                                          color: AppColors.bgPrimary,
                                          size: 32,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                GridView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 1.1,
                                  ),
                                  itemCount: state.projectGetAllServicesState!.getAllServicesResponse!.services!
                                      .where((service) => state.searchText == null ||
                                      state.searchText!.isEmpty ||
                                      service.name!.toLowerCase().contains(state.searchText!.toLowerCase()))
                                      .length,
                                  itemBuilder: (context, index) {
                                    final filteredServices = state.projectGetAllServicesState!.getAllServicesResponse!.services!
                                        .where((service) => state.searchText == null ||
                                        state.searchText!.isEmpty ||
                                        service.name!.toLowerCase().contains(state.searchText!.toLowerCase()))
                                        .toList();
                                    final service = filteredServices[index];
                                    final serviceName = service.name?.toLowerCase() ?? "";
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: borderRadius.br_12,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.grey1.withOpacity(0.2),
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
                                            // Add service detail navigation here
                                          },
                                          child: Padding(
                                            padding: edge_insets_16,
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: 52,
                                                  height: 52,
                                                  decoration: BoxDecoration(
                                                    color: _getServiceColor(serviceName).withOpacity(0.15),
                                                    borderRadius: borderRadius.br_12,
                                                  ),
                                                  child: Icon(
                                                    _getServiceIcon(serviceName),
                                                    color: _getServiceColor(serviceName),
                                                    size: 26,
                                                  ),
                                                ),
                                                SizedBox(height: 12),
                                                Text(
                                                  service.name ?? "Unnamed Service",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.bgPrimary,
                                                  ),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                if(AuthenticationUtils.loggedUser!.user!.role != 0 || AuthenticationUtils.loggedUser!.user!.id == service.createdBy!.id)
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      ProjectDeleteServicePopup(
                                                        service: service,
                                                        onPopupClosed: (popupData) async {
                                                          if(popupData.status == BooleanStatus.success){
                                                            await fetchRecords(context);
                                                          }
                                                        },
                                                      ),
                                                      ProjectUpdateServicePopup(
                                                        service: service,
                                                        onPopupClosed: (popupData) async {
                                                          if(popupData.status == BooleanStatus.success){
                                                            await fetchRecords(context);
                                                          }
                                                        },
                                                      )
                                                    ],
                                                  )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          )
                      )
                          : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.spa_outlined,
                              size: 64,
                              color: AppColors.grey1.withOpacity(0.5),
                            ),
                            SizedBox(height: 16),
                            Text(
                              "No services available",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.grey1,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Add services to display them here",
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
                      // Header Stats

                      // Bottom spacing
                      SizedBox(height: 16),
                    ],
                  ),
                ))
              ],
            )),
            floatingActionButton: state.projectGetAllServicesState?.getAllServicesResponse != null
                ? Container(
              margin: edge_insets_b_50,
              padding: edge_insets_x_16,
              child: ProjectCreateServicePopup(
                onPopupClosed: (popupData) async{
                  if(popupData.status == BooleanStatus.success){
                    await fetchRecords(context);
                  }
                },
              ),
            )
                : SizedBox(),
          );
        },
      ),
    );
  }

  Color _getServiceColor(String serviceName) {
    if (serviceName.contains('hair') || serviceName.contains('cut') || serviceName.contains('style')) {
      return Colors.brown.shade600;
    } else if (serviceName.contains('facial') || serviceName.contains('skin') || serviceName.contains('face')) {
      return Colors.pink.shade400;
    } else if (serviceName.contains('massage') || serviceName.contains('spa') || serviceName.contains('relax')) {
      return Colors.teal.shade500;
    } else if (serviceName.contains('nail') || serviceName.contains('manicure') || serviceName.contains('pedicure')) {
      return Colors.purple.shade500;
    } else if (serviceName.contains('wax') || serviceName.contains('hair removal')) {
      return Colors.orange.shade500;
    } else if (serviceName.contains('makeup') || serviceName.contains('cosmetic')) {
      return Colors.red.shade400;
    } else {
      return AppColors.bgPrimary;
    }
  }

  IconData _getServiceIcon(String serviceName) {
    if (serviceName.contains('hair') || serviceName.contains('cut')) {
      return Icons.cut;
    } else if (serviceName.contains('facial')) {
      return Icons.face;
    } else if (serviceName.contains('massage') || serviceName.contains('spa')) {
      return Icons.spa;
    } else if (serviceName.contains('nail') || serviceName.contains('manicure') || serviceName.contains('pedicure')) {
      return Icons.brush;
    } else if (serviceName.contains('wax')) {
      return Icons.hot_tub;
    } else if (serviceName.contains('makeup')) {
      return Icons.palette;
    } else if (serviceName.contains('style') || serviceName.contains('styling')) {
      return Icons.style;
    } else if (serviceName.contains('color') || serviceName.contains('dye')) {
      return Icons.format_paint;
    } else if (serviceName.contains('treatment')) {
      return Icons.medical_services;
    } else {
      return Icons.auto_awesome;
    }
  }

  @override
  ProjectServicesScreenCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectServicesScreenCubit cubit = ProjectServicesScreenCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}