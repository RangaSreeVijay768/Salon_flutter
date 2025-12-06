import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_get_records_by_date_controller.dart';
import 'project_get_records_by_date_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectGetRecordsByDate
    extends BaseStatelessWidget<ProjectGetRecordsByDateController,
        ProjectGetRecordsByDateCubit,
        ProjectGetRecordsByDateState> {
  DateTime date;
  ProjectGetRecordsByDate({Key? key, super.controller, super.onStateChanged, required this.date})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectGetRecordsByDateCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectGetRecordsByDateCubit,
          ProjectGetRecordsByDateState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Container();
        },
      ),
    );
  }

  @override
  ProjectGetRecordsByDateCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectGetRecordsByDateCubit cubit = ProjectGetRecordsByDateCubit(
        context: context, dateTime: date);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
