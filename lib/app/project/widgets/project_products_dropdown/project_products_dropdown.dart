import 'package:basic/app/core/widgets/base_multi_dropdown_widget.dart';
import 'package:basic/app/project/models/products_models.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_products_dropdown_controller.dart';
import 'project_products_dropdown_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';


class ProjectProductsDropdown
    extends BaseStatelessWidget<ProjectProductsDropdownController,
        ProjectProductsDropdownCubit,
        ProjectProductsDropdownState> {

  final List<Products> products;
  final double? width;
  final List<String>? initialIds;

  ProjectProductsDropdown({
    Key? key,
    super.controller,
    super.onStateChanged,
    required this.products,
    this.width,
    this.initialIds,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectProductsDropdownCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectProductsDropdownCubit,
          ProjectProductsDropdownState>(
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

          return Container(
            width: dropdownWidth,
            child: BaseMultiDropdownWidget<Products>(
              items: products,
              selectedItems: initialIds != null
                  ? products
                  .where((product) => initialIds!.contains(product.id))
                  .toList()
                  : [],
              hintText: "Products",
              width: dropdownWidth,
              showSearchBox: true,
              onChanged: (selectedProducts) {
                getCubit(context).emitState(
                  state.copyWith(
                    productIds: selectedProducts.map((p) => p.id).toList(),
                  ),
                );
              },
              itemAsString: (Products p) => p.name ?? '',
            ),
          );
        },
      ),
    );
  }

  @override
  ProjectProductsDropdownCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectProductsDropdownCubit cubit =
    ProjectProductsDropdownCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
