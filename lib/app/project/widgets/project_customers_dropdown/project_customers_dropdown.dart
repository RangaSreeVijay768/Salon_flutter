import 'package:basic/app/core/widgets/base_dropdown_widget.dart';
import 'package:basic/app/project/models/customers_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_customers_dropdown_controller.dart';
import 'project_customers_dropdown_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';
import 'package:collection/collection.dart';

class ProjectCustomersDropdown
    extends BaseStatelessWidget<ProjectCustomersDropdownController,
        ProjectCustomersDropdownCubit,
        ProjectCustomersDropdownState> {
  double? width;
  List<Customers> customers;
  String? initialId;
  ProjectCustomersDropdown({Key? key, super.controller, super.onStateChanged, required this.customers, this.width, this.initialId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCustomersDropdownCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectCustomersDropdownCubit,
          ProjectCustomersDropdownState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          final isLargeScreen = MediaQuery.of(context).size.width > 600;
          final dropdownWidth = isLargeScreen
              ? MediaQuery.of(context).size.width * ((width ?? 2) /2)
              : MediaQuery.of(context).size.width * (width ?? 1);

          return Container(
              width: dropdownWidth,
              child: BaseDropdownWidget<Customers>(
                items: customers,
                selectedItem: initialId != null
                    ? customers.firstWhereOrNull(
                        (customer) => customer.id == initialId
                )
                    : null,
                hintText: "Customer",
                width: dropdownWidth,
                showLabelText: true,
                showSearchBox: true,
                filterFn: (customer, filter) {
                  final text = filter.toLowerCase();
                  final nameMatch =
                      customer.name?.toLowerCase().contains(text) ?? false;
                  final contactMatch =
                      customer.contact != null &&
                          customer.contact!.toLowerCase().contains(text);
                  return nameMatch || contactMatch;
                },
                onChanged: (customer){
                  getCubit(context).emitState(state.copyWith(customerId: customer?.id));
                },
                itemAsString: (Customers? customer) => "${customer?.name ?? ""}\n${customer?.contact ?? ""}",
              )
          );
        },
      ),
    );
  }

  @override
  ProjectCustomersDropdownCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCustomersDropdownCubit cubit = ProjectCustomersDropdownCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
