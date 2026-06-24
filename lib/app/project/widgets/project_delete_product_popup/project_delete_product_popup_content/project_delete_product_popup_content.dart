import 'package:basic/app/project/models/products_models.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:basic/app/core/widgets/base_alert_dialog.dart';

import '../project_delete_product_popup_data.dart';
import 'project_delete_product_popup_content_controller.dart';
import 'project_delete_product_popup_content_cubit.dart';

import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/modals/popup_data.dart';
import 'package:basic/app/core/modals/base_alert_popup_content/base_alert_popup_content.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectDeleteProductPopupContent
    extends BaseAlertPopupContent<
        ProjectDeleteProductPopupContentController,
        ProjectDeleteProductPopupContentCubit,
        ProjectDeleteProductPopupContentState,
        ProjectDeleteProductPopupData> {
  Products product;

  ProjectDeleteProductPopupContent({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectDeleteProductPopupContentCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectDeleteProductPopupContentCubit,
          ProjectDeleteProductPopupContentState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);

          return BaseAlertDialog(
            loadingButton: state.loadingButton!,
            title: 'Delete Product',
            submitButtonTitle: "Delete",
            submitButtonStyle: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.redAccent, width: 2),
              shape:
              RoundedRectangleBorder(borderRadius: borderRadius.br_5),
              foregroundColor: Colors.red,
              disabledForegroundColor: Colors.redAccent,
            ),
            submitButtonTitleColor: Colors.red,
            body: Container(
              padding: edge_insets_x_16,
              margin: edge_insets_y_16,
              child: Column(
                children: [
                  Text(
                    "Are you sure you want to delete?",
                    style: TextStyle(
                      fontWeight: Fonts.f500,
                      fontSize: Fonts.fontSize16,
                    ),
                  ),
                  Text(
                    product.name!,
                    style: TextStyle(
                      fontSize: Fonts.fontSize18,
                      fontWeight: Fonts.f500,
                    ),
                  ),
                ],
              ),
            ),
            onSubmit: (state.deleteProductStatus == BooleanStatus.pending ||
                state.loadingButton!)
                ? null
                : () async {
              getCubit(context).setLoadingButtonStatus(true);

              await getCubit(context).deleteProduct(
                getCubit(context).createRequestData(
                  productId: product.id!,
                ),
              );

              closePopup(
                  context, PopupData(status: BooleanStatus.success));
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
  ProjectDeleteProductPopupContentCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectDeleteProductPopupContentCubit cubit =
    ProjectDeleteProductPopupContentCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
