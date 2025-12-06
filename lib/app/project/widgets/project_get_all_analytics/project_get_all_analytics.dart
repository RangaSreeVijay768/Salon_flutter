import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_get_all_analytics_controller.dart';
import 'project_get_all_analytics_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectGetAllAnalytics
    extends BaseStatelessWidget<ProjectGetAllAnalyticsController,
        ProjectGetAllAnalyticsCubit,
        ProjectGetAllAnalyticsState> {
  DateTime startDate;
  DateTime endDate;
  ProjectGetAllAnalytics({Key? key, super.controller, super.onStateChanged, required this.endDate, required this.startDate})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectGetAllAnalyticsCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectGetAllAnalyticsCubit,
          ProjectGetAllAnalyticsState>(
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
  ProjectGetAllAnalyticsCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectGetAllAnalyticsCubit cubit = ProjectGetAllAnalyticsCubit(
        context: context, startDate: startDate, endDate: endDate);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
