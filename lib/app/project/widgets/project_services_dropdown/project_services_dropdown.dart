import 'package:basic/app/core/widgets/base_multi_dropdown_widget.dart';
import 'package:basic/app/project/models/services_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_services_dropdown_controller.dart';
import 'project_services_dropdown_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectServicesDropdown
    extends BaseStatelessWidget<ProjectServicesDropdownController,
        ProjectServicesDropdownCubit,
        ProjectServicesDropdownState> {
  List<Services> services;
  double? width;
  List<String>? initialIds;
  ProjectServicesDropdown({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.services,
    this.width,
    this.initialIds,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectServicesDropdownCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectServicesDropdownCubit,
          ProjectServicesDropdownState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          final isLargeScreen = MediaQuery.of(context).size.width > 600;
          final dropdownWidth = isLargeScreen
              ? MediaQuery.of(context).size.width * ((width ?? 2) / 2)
              : MediaQuery.of(context).size.width * (width ?? 1);

          // Preselect services if initialIds are provided
          final preSelectedServices = initialIds != null
              ? services
              .where((service) => initialIds!.contains(service.id))
              .toList()
              : [];

          return Container(
            width: dropdownWidth,
            child: BaseMultiDropdownWidget<Services>(
              items: services,
              selectedItems: initialIds != null
                  ? services
                  .where((service) => initialIds!.contains(service.id))
                  .toList()
                  : [],
              hintText: "Service",
              width: dropdownWidth,
              showSearchBox: true,
              onChanged: (selectedServices) {
                getCubit(context).emitState(
                  state.copyWith(
                    serviceIds: selectedServices.map((s) => s.id).toList(),
                  ),
                );
              },
              itemAsString: (Services service) => service.name ?? '',
            ),
          );
        },
      ),
    );
  }

  @override
  ProjectServicesDropdownCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectServicesDropdownCubit cubit =
    ProjectServicesDropdownCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
