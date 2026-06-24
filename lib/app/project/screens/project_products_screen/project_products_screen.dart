import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/models/products_models.dart';
import 'package:basic/app/project/widgets/project_create_product_popup/project_create_product_popup.dart';
import 'package:basic/app/project/widgets/project_delete_product_popup/project_delete_product_popup.dart';
import 'package:basic/app/project/widgets/project_get_all_products/project_get_all_products.dart';
import 'package:basic/app/project/widgets/project_get_all_products/project_get_all_products_controller.dart';
import 'package:basic/app/project/widgets/project_update_product_popup/project_update_product_popup.dart';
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
import 'project_products_screen_controller.dart';
import 'project_products_screen_cubit.dart';
import '/app/core/widgets/base_stateless_widget.dart';

class ProjectProductsScreen
    extends BaseStatelessWidget<ProjectProductsScreenController,
        ProjectProductsScreenCubit,
        ProjectProductsScreenState> {
  ProjectProductsScreen({Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  ProjectGetAllProductsController projectGetAllProductsController =
  ProjectGetAllProductsController();

  // Fetch products with loader
  Future<void> fetchRecords(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetAllProductsController.getChildCubit().getAllProducts(
        projectGetAllProductsController
            .getChildCubit()
            .createRequestData(),
      );
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectProductsScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectProductsScreenCubit,
          ProjectProductsScreenState>(
        listener: (context, state) {
          onStateChanged?.call(state);
        },
        builder: (context, state) {
          initializeController(context);

          return Scaffold(
            backgroundColor: AppColors.white,
            appBar: AppBar(
              title: Text(
                "Inventory",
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
                // Search + Refresh Row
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
                            decoration: InputStyles.formTemplateInput(
                                hintText: 'Search products by name...'),
                            onChanged: (value) {
                              getCubit(context)
                                  .emitState(state.copyWith(searchText: value));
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

                Expanded(
                  child: Container(
                    padding: edge_insets_16,
                    child: Column(
                      children: [
                        ProjectGetAllProducts(
                          controller: projectGetAllProductsController,
                          onStateChanged: (dataState) {
                            getCubit(context).emitState(
                              state.copyWith(projectGetAllProductsState: dataState),
                            );
                          },
                        ),

                        state.projectGetAllProductsState?.getAllProductsResponse != null
                            ? state.projectGetAllProductsState!.getAllProductsResponse!.products!.isNotEmpty
                            ? Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                // Stats Cards Row
                                Container(
                                  margin: edge_insets_b_16,
                                  child: Row(
                                    children: [
                                      // Total Products Card
                                      Expanded(
                                        child: _buildStatsCard(
                                          title: "Total Products",
                                          value: state
                                              .projectGetAllProductsState!
                                              .getAllProductsResponse!
                                              .products!
                                              .length
                                              .toString(),
                                          icon: Icons.shopping_bag_outlined,
                                          color: AppColors.bgPrimary,
                                        ),
                                      ),
                                      SizedBox(width: 12),

                                      // Total Stock Card
                                      Expanded(
                                        child: _buildStatsCard(
                                          title: "Total Stock",
                                          value: _calculateTotalStock(state
                                              .projectGetAllProductsState!
                                              .getAllProductsResponse!
                                              .products!),
                                          icon: Icons.inventory_2_outlined,
                                          color: Colors.green.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(height: 8),

                                // List of Products
                                ListView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: state.projectGetAllProductsState!.getAllProductsResponse!.products!
                                      .where((p) =>
                                  state.searchText == null ||
                                      state.searchText!.isEmpty ||
                                      p.name!.toLowerCase().contains(
                                        state.searchText!
                                            .toLowerCase(),
                                      ))
                                      .length,
                                  itemBuilder: (context, index) {
                                    final filteredProducts = state
                                        .projectGetAllProductsState!
                                        .getAllProductsResponse!
                                        .products!
                                        .where((p) =>
                                    state.searchText == null ||
                                        state.searchText!.isEmpty ||
                                        p.name!.toLowerCase()
                                            .contains(state.searchText!
                                            .toLowerCase()))
                                        .toList();

                                    final product = filteredProducts[index];
                                    final productName =
                                        product.name?.toLowerCase() ?? "";
                                    final productColor = _getProductColor(productName);
                                    final iconColor = productColor;

                                    return Container(
                                      margin: edge_insets_b_16,
                                      child: _buildProductCard(
                                        context: context,
                                        product: product,
                                        productName: productName,
                                        productColor: productColor,
                                        iconColor: iconColor,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        )
                            : Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.inventory_2_outlined,
                                size: 64,
                                color: AppColors.grey1.withOpacity(0.5),
                              ),
                              SizedBox(height: 16),
                              Text(
                                "No products available",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.grey1,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Add products to display them here",
                                style: TextStyle(
                                  fontSize: 14,
                                  color:
                                  AppColors.grey1.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        )
                            : Center(
                          child: LoadingWidget.loadingWidget(context),
                        ),

                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            )),

            // Floating Button
            floatingActionButton:
            state.projectGetAllProductsState?.getAllProductsResponse !=
                null
                ? Container(
              margin: edge_insets_b_50,
              padding: edge_insets_x_16,
              child: ProjectCreateProductPopup(
                onPopupClosed: (popupData) async {
                  if (popupData.status == BooleanStatus.success) {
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

  // Build Product Card Widget
  Widget _buildProductCard({
    required BuildContext context,
    required Products product,
    required String productName,
    required Color productColor,
    required Color iconColor,
  }) {
    return Container(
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius.br_12,
          onTap: () {
            // navigate to product details if needed
          },
          child: Padding(
            padding: edge_insets_16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product Icon
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: productColor.withOpacity(0.15),
                            borderRadius: borderRadius.br_12,
                          ),
                          child: Icon(
                            _getProductIcon(productName),
                            color: productColor,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 12),

                        // Product Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Name and Description
                              Text(
                                product.name ?? "Unnamed Product",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.bgPrimary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4),
                              Text(
                                "₹${product.price?.toStringAsFixed(2) ?? '0.00'}",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.green.shade700,
                                ),
                              ),

                              SizedBox(height: 12),

                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Avail Qty",
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.grey1,
                              ),
                            ),
                            SizedBox(height: 4),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: (product.quantity ?? 0) <= 0
                                    ? Colors.red.shade50
                                    : (product.quantity ?? 0) < 10
                                    ? Colors.orange.shade50
                                    : Colors.green.shade50,
                                borderRadius: borderRadius.br_8,
                                border: Border.all(
                                  color: (product.quantity ?? 0) <= 0
                                      ? Colors.red.shade200
                                      : (product.quantity ?? 0) < 10
                                      ? Colors.orange.shade200
                                      : Colors.green.shade200,
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                (product.quantity ?? 0).toStringAsFixed(0),
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: (product.quantity ?? 0) <= 0
                                      ? Colors.red.shade700
                                      : (product.quantity ?? 0) < 10
                                      ? Colors.orange.shade700
                                      : Colors.green.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: 12),

                        // Action Buttons Column (for authorized users)
                      ],
                    ),
                    Text(
                      product.description!,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.grey1,
                      ),
                      // maxLines: 2,
                      // overflow: TextOverflow.ellipsis,
                    )
                  ],
                )),
                if (AuthenticationUtils.loggedUser!.user!.role != 0 ||
                    AuthenticationUtils.loggedUser!.user!.id ==
                        product.createdBy!.id)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ProjectUpdateProductPopup(
                        product: product,
                        onPopupClosed: (popupData) async {
                          if (popupData.status == BooleanStatus.success) {
                            await fetchRecords(context);
                          }
                        },
                      ),
                      SizedBox(height: 8),
                      ProjectDeleteProductPopup(
                        product: product,
                        onPopupClosed: (popupData) async {
                          if (popupData.status == BooleanStatus.success) {
                            await fetchRecords(context);
                          }
                        },
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Build Stats Card Widget
  Widget _buildStatsCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: edge_insets_16,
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
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.grey1,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: edge_insets_10,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: borderRadius.br_8,
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  // Calculate total quantity
  String _calculateTotalStock(List<Products> products) {
    double total = 0;
    for (var product in products) {
      total += product.quantity ?? 0;
    }
    return total.toStringAsFixed(0);
  }

  // Color logic based on product category/name
  Color _getProductColor(String name) {
    if (name.contains("shampoo") || name.contains("wash")) return Colors.blue.shade700;
    if (name.contains("cream") || name.contains("lotion")) return Colors.pink.shade700;
    if (name.contains("oil")) return Colors.orange.shade700;
    if (name.contains("soap")) return Colors.green.shade700;
    if (name.contains("serum")) return Colors.purple.shade700;
    if (name.contains("gel")) return Colors.teal.shade700;
    return AppColors.bgPrimary;
  }

  IconData _getProductIcon(String name) {
    if (name.contains("shampoo") || name.contains("wash"))
      return Icons.water_drop_outlined;
    if (name.contains("cream") || name.contains("lotion"))
      return Icons.face_retouching_natural_outlined;
    if (name.contains("oil")) return Icons.opacity_outlined;
    if (name.contains("soap")) return Icons.soap_outlined;
    if (name.contains("serum")) return Icons.science_outlined;
    if (name.contains("gel")) return Icons.blur_on_outlined;
    return Icons.shopping_bag_outlined;
  }

  @override
  ProjectProductsScreenCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectProductsScreenCubit cubit =
    ProjectProductsScreenCubit(context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}