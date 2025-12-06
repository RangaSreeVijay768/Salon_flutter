import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_get_filtered_records_controller.dart';
import 'project_get_filtered_records_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectGetFilteredRecords
    extends BaseStatelessWidget<ProjectGetFilteredRecordsController,
        ProjectGetFilteredRecordsCubit,
        ProjectGetFilteredRecordsState> {
  ProjectGetFilteredRecords({Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectGetFilteredRecordsCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectGetFilteredRecordsCubit,
          ProjectGetFilteredRecordsState>(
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
  ProjectGetFilteredRecordsCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectGetFilteredRecordsCubit cubit = ProjectGetFilteredRecordsCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
