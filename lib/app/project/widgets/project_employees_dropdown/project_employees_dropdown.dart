// import 'package:basic/app/core/widgets/base_dropdown_widget.dart';
// import 'package:basic/app/project/models/employees_models.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter/material.dart';
// import '/app/themes/borders.dart';
// import '/app/themes/edge_insets.dart';
// import 'package:go_router/go_router.dart';
//
// import 'project_employees_dropdown_controller.dart';
// import 'project_employees_dropdown_cubit.dart';
//
// import '/app/core/widgets/base_stateless_widget.dart';
//
// class ProjectEmployeesDropdown
//     extends BaseStatelessWidget<ProjectEmployeesDropdownController,
//         ProjectEmployeesDropdownCubit,
//         ProjectEmployeesDropdownState> {
//   List<Employees> employees;
//   double? width;
//   String? initialId;
//   ProjectEmployeesDropdown({Key? key, super.controller, super.onStateChanged, required this.employees, this.width, this.initialId})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider<ProjectEmployeesDropdownCubit>(
//       create: (context) => createCubitAndAssignToController(context),
//       child: BlocConsumer<
//           ProjectEmployeesDropdownCubit,
//           ProjectEmployeesDropdownState>(
//         listener: (context, state) {
//           if (onStateChanged != null) {
//             onStateChanged!(state);
//           }
//         },
//         builder: (context, state) {
//           initializeController(context);
//           final isLargeScreen = MediaQuery.of(context).size.width > 600;
//           final dropdownWidth = isLargeScreen
//               ? MediaQuery.of(context).size.width * ((width ?? 2) /2)
//               : MediaQuery.of(context).size.width * (width ?? 1);
//
//           return Container(
//               width: dropdownWidth,
//               child: BaseDropdownWidget<Employees>(
//                 items: employees,
//                 selectedItem: initialId != null
//                     ? employees.firstWhere(
//                         (employee) => employee.id == initialId
//                 )
//                     : null,
//                 hintText: "Employee",
//                 width: dropdownWidth,
//                 showSearchBox: true,
//                 onChanged: (employee){
//                   getCubit(context).emitState(state.copyWith(employeeId: employee?.id));
//                 },
//                 itemAsString: (Employees? employee) => employee?.name ?? '',
//               )
//           );
//         },
//       ),
//     );
//   }
//
//   @override
//   ProjectEmployeesDropdownCubit createCubitAndAssignToController(
//       BuildContext context) {
//     ProjectEmployeesDropdownCubit cubit = ProjectEmployeesDropdownCubit(
//         context: context);
//     controller?.cubit = cubit;
//     controller?.childContext = context;
//     return cubit;
//   }
// }




import 'package:basic/app/core/widgets/base_multi_dropdown_widget.dart';
import 'package:basic/app/project/models/employees_models.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_employees_dropdown_controller.dart';
import 'project_employees_dropdown_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectEmployeesDropdown
    extends BaseStatelessWidget<ProjectEmployeesDropdownController,
        ProjectEmployeesDropdownCubit,
        ProjectEmployeesDropdownState> {
  List<Employees> employees;
  double? width;
  List<String?>? initialIds;
  ProjectEmployeesDropdown({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.employees,
    this.width,
    this.initialIds,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectEmployeesDropdownCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectEmployeesDropdownCubit,
          ProjectEmployeesDropdownState>(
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

          // Preselect employees if initialIds provided
          final preSelectedEmployees = initialIds != null
              ? employees
              .where((employee) => initialIds!.contains(employee.id))
              .toList()
              : [];

          return Container(
            width: dropdownWidth,
            child: BaseMultiDropdownWidget<Employees>(
              items: employees,
              selectedItems: initialIds != null
                  ? employees
                  .where((employee) => initialIds!.contains(employee.id))
                  .toList()
                  : [],
              hintText: "Employee",
              width: dropdownWidth,
              showSearchBox: true,
              onChanged: (selectedEmployees) {
                getCubit(context).emitState(
                  state.copyWith(
                    employeeIds: selectedEmployees.map((e) => e.id).toList(), // store ids
                  ),
                );
              },
              itemAsString: (Employees employee) => employee.name ?? '',
            ),
          );
        },
      ),
    );
  }

  @override
  ProjectEmployeesDropdownCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectEmployeesDropdownCubit cubit =
    ProjectEmployeesDropdownCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
