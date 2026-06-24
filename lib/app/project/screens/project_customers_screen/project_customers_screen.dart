import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/models/customers_models.dart';
import 'package:basic/app/project/widgets/project_create_customer_popup/project_create_customer_popup.dart';
import 'package:basic/app/project/widgets/project_delete_customer_popup/project_delete_customer_popup.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers_controller.dart';
import 'package:basic/app/project/widgets/project_update_customer_popup/project_update_customer_popup.dart';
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
import 'package:intl/intl.dart';

import 'project_customers_screen_controller.dart';
import 'project_customers_screen_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectCustomersScreen
    extends BaseStatelessWidget<ProjectCustomersScreenController,
        ProjectCustomersScreenCubit,
        ProjectCustomersScreenState> {
  ProjectCustomersScreen({Key? key, super.controller, super.onStateChanged})
      : super(key: key);
  ProjectGetAllCustomersController projectGetAllCustomersController = ProjectGetAllCustomersController();
  Future<void> fetchCustomers(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetAllCustomersController.getChildCubit().getAllCustomers(
        projectGetAllCustomersController.getChildCubit().createRequestData(),
      );
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }

  Widget _buildDateBadge(DateTime? date, String label, Color color) {
    if (date == null) return SizedBox();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            label == 'Birthday' ? Icons.cake : Icons.favorite,
            color: color,
            size: 12,
          ),
          SizedBox(width: 4),
          Text(
            '${DateFormat('dd MMM').format(date)}',
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectCustomersScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectCustomersScreenCubit,
          ProjectCustomersScreenState>(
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
                "Customers",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: AppColors.bgPrimary,
                ),
              ),
              centerTitle: true,
              elevation: 0,
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.bgPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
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
                          child: TextFormField(
                            decoration: InputStyles.formTemplateInput(hintText: 'Search customers by name...'),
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
                            await fetchCustomers(context);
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
                      ProjectGetAllCustomers(
                        controller: projectGetAllCustomersController,
                        onStateChanged: (projectGetAllCustomersState){
                          getCubit(context).emitState(state.copyWith(projectGetAllCustomersState: projectGetAllCustomersState));
                        },
                      ),

                      state.projectGetAllCustomersState?.getAllCustomersResponse != null
                          ? state.projectGetAllCustomersState!.getAllCustomersResponse!.customers!.isNotEmpty
                          ? Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                // Enhanced Stats Card
                                Container(
                                  width: double.infinity,
                                  padding: edge_insets_24,
                                  margin: edge_insets_b_20,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        AppColors.bgPrimary.withOpacity(0.1),
                                        AppColors.bgPrimary.withOpacity(0.05),
                                      ],
                                    ),
                                    borderRadius: borderRadius.br_16,
                                    border: Border.all(
                                      color: AppColors.bgPrimary.withOpacity(0.1),
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Total Customers",
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.grey1,
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            Text(
                                              state.projectGetAllCustomersState!.getAllCustomersResponse!.customers!.length.toString(),
                                              style: TextStyle(
                                                fontSize: 36,
                                                fontWeight: FontWeight.w800,
                                                color: AppColors.bgPrimary,
                                                height: 1.1,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: edge_insets_16,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              AppColors.bgPrimary,
                                              AppColors.bgPrimary.withOpacity(0.8),
                                            ],
                                          ),
                                          borderRadius: borderRadius.br_12,
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.bgPrimary.withOpacity(0.3),
                                              blurRadius: 8,
                                              offset: Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          Icons.people_alt_rounded,
                                          color: AppColors.white,
                                          size: 36,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Section Header
                                Container(
                                  padding: edge_insets_b_16.add(edge_insets_x_5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Customer List",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.bgPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Enhanced Customers List
                                ListView.separated(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: state.projectGetAllCustomersState!.getAllCustomersResponse!.customers!
                                      .where((customer) => state.searchText == null ||
                                      state.searchText!.isEmpty ||
                                      customer.name!.toLowerCase().contains(state.searchText!.toLowerCase()) ||
                                      (customer.contact != null &&
                                          customer.contact!.isNotEmpty &&
                                          customer.contact!
                                              .toLowerCase()
                                              .contains(state.searchText!.toLowerCase())))
                                      .length,
                                  separatorBuilder: (context, index) => SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    final today = DateTime.now();

                                    final allCustomers = state.projectGetAllCustomersState!
                                        .getAllCustomersResponse!
                                        .customers!
                                        .where((customer) =>
                                    state.searchText == null ||
                                        state.searchText!.isEmpty ||
                                        customer.name!
                                            .toLowerCase()
                                            .contains(state.searchText!.toLowerCase()) ||
                                        (customer.contact != null &&
                                            customer.contact!.isNotEmpty &&
                                            customer.contact!
                                                .toLowerCase()
                                                .contains(state.searchText!.toLowerCase())))
                                        .toList();

                                    final todayWishCustomers = <Customers>[];
                                    final remainingCustomers = <Customers>[];

                                    for (final customer in allCustomers) {
                                      final hasBirthdayToday =
                                          customer.birthDate != null &&
                                              customer.contact != null &&
                                              customer.contact!.isNotEmpty &&
                                              customer.birthDate!.day == today.day &&
                                              customer.birthDate!.month == today.month;

                                      final hasAnniversaryToday =
                                          customer.anniversaryDate != null &&
                                              customer.contact != null &&
                                              customer.contact!.isNotEmpty &&
                                              customer.anniversaryDate!.day == today.day &&
                                              customer.anniversaryDate!.month == today.month;

                                      if (hasBirthdayToday || hasAnniversaryToday) {
                                        todayWishCustomers.add(customer);
                                      } else {
                                        remainingCustomers.add(customer);
                                      }
                                    }

                                    // ✅ final list: wish customers first, rest unchanged
                                    final filteredCustomers = [
                                      ...todayWishCustomers,
                                      ...remainingCustomers,
                                    ];
                                    final customer = filteredCustomers[index];

                                    final isTodayBirthday = customer.birthDate != null &&
                                        customer.birthDate!.day == today.day &&
                                        customer.birthDate!.month == today.month;

                                    final isTodayAnniversary = customer.anniversaryDate != null &&
                                        customer.anniversaryDate!.day == today.day &&
                                        customer.anniversaryDate!.month == today.month;

                                    return Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: borderRadius.br_16,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.grey1.withOpacity(0.08),
                                            blurRadius: 12,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                        border: Border.all(
                                          color: (isTodayBirthday || isTodayAnniversary)
                                              ? Colors.amber.withOpacity(0.3)
                                              : AppColors.grey2.withOpacity(0.1),
                                          width: (isTodayBirthday || isTodayAnniversary) ? 2 : 1,
                                        ),
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          borderRadius: borderRadius.br_16,
                                          onTap: () {
                                            // Add customer detail navigation here
                                          },
                                          child: Padding(
                                            padding: edge_insets_16,
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                // Enhanced Avatar with Status
                                                Stack(
                                                  children: [
                                                    Container(
                                                      width: 52,
                                                      height: 52,
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: [
                                                            AppColors.bgPrimary,
                                                            AppColors.bgPrimary.withOpacity(0.7),
                                                          ],
                                                        ),
                                                        borderRadius: borderRadius.br_12,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: AppColors.bgPrimary.withOpacity(0.2),
                                                            blurRadius: 6,
                                                            offset: Offset(0, 2),
                                                          ),
                                                        ],
                                                      ),
                                                      child: Icon(
                                                        Icons.person_rounded,
                                                        color: AppColors.white,
                                                        size: 24,
                                                      ),
                                                    ),
                                                    if (isTodayBirthday || isTodayAnniversary)
                                                      Positioned(
                                                        top: -2,
                                                        right: -2,
                                                        child: Container(
                                                          padding: EdgeInsets.all(4),
                                                          decoration: BoxDecoration(
                                                            color: Colors.amber,
                                                            shape: BoxShape.circle,
                                                            border: Border.all(color: AppColors.white, width: 2),
                                                          ),
                                                          child: Icon(
                                                            isTodayBirthday ? Icons.cake : Icons.favorite,
                                                            color: AppColors.white,
                                                            size: 10,
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                                SizedBox(width: 16),

                                                // Customer Info
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              customer.name!,
                                                              style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight: FontWeight.w600,
                                                                color: AppColors.bgPrimary,
                                                              ),
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ),
                                                          if (customer.birthDate != null || customer.anniversaryDate != null)
                                                            Row(
                                                              children: [
                                                                if (customer.birthDate != null)
                                                                  _buildDateBadge(customer.birthDate!, 'Birthday', Colors.pink),
                                                                if (customer.birthDate != null && customer.anniversaryDate != null)
                                                                  SizedBox(width: 6),
                                                                if (customer.anniversaryDate != null)
                                                                  _buildDateBadge(customer.anniversaryDate!, 'Anniversary', Colors.purple),
                                                              ],
                                                            ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 6),

                                                      Row(
                                                        children: [
                                                          Icon(
                                                            Icons.phone_rounded,
                                                            size: 14,
                                                            color: AppColors.grey1,
                                                          ),
                                                          SizedBox(width: 6),
                                                          Expanded(
                                                            child: Text(
                                                              customer.contact!.isNotEmpty ?
                                                              customer.contact!.startsWith('91')
                                                                  ? customer.contact!.substring(2)
                                                                  : customer.contact! : "No Contact",
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                color: AppColors.grey1,
                                                              ),
                                                              maxLines: 1,
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ),
                                                        ],
                                                      ),

                                                      // if (customer.birthDate != null || customer.anniversaryDate != null)
                                                      //   Padding(
                                                      //     padding: const EdgeInsets.only(top: 8),
                                                      //     child: Row(
                                                      //       children: [
                                                      //         if (customer.birthDate != null)
                                                      //           Expanded(
                                                      //             child: Container(
                                                      //               padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                      //               decoration: BoxDecoration(
                                                      //                 color: Colors.pink.withOpacity(0.05),
                                                      //                 borderRadius: BorderRadius.circular(8),
                                                      //                 border: Border.all(color: Colors.pink.withOpacity(0.2)),
                                                      //               ),
                                                      //               child: Row(
                                                      //                 mainAxisSize: MainAxisSize.min,
                                                      //                 children: [
                                                      //                   Icon(
                                                      //                     Icons.cake,
                                                      //                     size: 14,
                                                      //                     color: Colors.pink,
                                                      //                   ),
                                                      //                   SizedBox(width: 6),
                                                      //                   Expanded(
                                                      //                     child: Text(
                                                      //                       DateFormat('dd MMM yyyy').format(customer.birthDate!),
                                                      //                       style: TextStyle(
                                                      //                         fontSize: 12,
                                                      //                         color: Colors.pink.shade700,
                                                      //                         fontWeight: FontWeight.w500,
                                                      //                       ),
                                                      //                       overflow: TextOverflow.ellipsis,
                                                      //                     ),
                                                      //                   ),
                                                      //                 ],
                                                      //               ),
                                                      //             ),
                                                      //           ),
                                                      //
                                                      //         if (customer.birthDate != null && customer.anniversaryDate != null)
                                                      //           SizedBox(width: 8),
                                                      //
                                                      //         if (customer.anniversaryDate != null)
                                                      //           Expanded(
                                                      //             child: Container(
                                                      //               padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                      //               decoration: BoxDecoration(
                                                      //                 color: Colors.purple.withOpacity(0.05),
                                                      //                 borderRadius: BorderRadius.circular(8),
                                                      //                 border: Border.all(color: Colors.purple.withOpacity(0.2)),
                                                      //               ),
                                                      //               child: Row(
                                                      //                 mainAxisSize: MainAxisSize.min,
                                                      //                 children: [
                                                      //                   Icon(
                                                      //                     Icons.favorite,
                                                      //                     size: 14,
                                                      //                     color: Colors.purple,
                                                      //                   ),
                                                      //                   SizedBox(width: 6),
                                                      //                   Expanded(
                                                      //                     child: Text(
                                                      //                       DateFormat('dd MMM yyyy').format(customer.anniversaryDate!),
                                                      //                       style: TextStyle(
                                                      //                         fontSize: 12,
                                                      //                         color: Colors.purple.shade700,
                                                      //                         fontWeight: FontWeight.w500,
                                                      //                       ),
                                                      //                       overflow: TextOverflow.ellipsis,
                                                      //                     ),
                                                      //                   ),
                                                      //                 ],
                                                      //               ),
                                                      //             ),
                                                      //           ),
                                                      //       ],
                                                      //     ),
                                                      //   ),

                                                      // 🎂 Birthday Wishes Button



                                                      if (isTodayBirthday && customer.contact != null && customer.contact!.isNotEmpty)
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 8),
                                                          child: ElevatedButton(
                                                            style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.pink,
                                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(8),
                                                              ),
                                                              elevation: 2,
                                                            ),
                                                            onPressed: () {
                                                              final mobile = customer.contact!.startsWith('91')
                                                                  ? customer.contact!
                                                                  : '91${customer.contact}';

                                                              getCubit(context).openWhatsApp(
                                                                mobile,
                                                                "🎉 Happy Birthday from RV Salon! 🎂✨\n"
                                                                    "Wishing you a wonderful day filled with joy and smiles.\n\n"
                                                                    "– Team RV Salon 💇‍♀️💇‍♂️",
                                                              );
                                                            },
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Icon(Icons.cake, size: 16, color: AppColors.white,),
                                                                SizedBox(width: 6),
                                                                const Text(
                                                                  "Send Birthday Wishes",
                                                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.white),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),

                                                      // 💍 Anniversary Wishes Button
                                                      if (isTodayAnniversary && customer.contact != null && customer.contact!.isNotEmpty)
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 8),
                                                          child: ElevatedButton(
                                                            style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.purple,
                                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(8),
                                                              ),
                                                              elevation: 2,
                                                            ),
                                                            onPressed: () {
                                                              final mobile = customer.contact!.startsWith('91')
                                                                  ? customer.contact!
                                                                  : '91${customer.contact}';

                                                              getCubit(context).openWhatsApp(
                                                                mobile,
                                                                "💐 Happy Anniversary from RV Salon! 💍✨\n"
                                                                    "Wishing you many more years of happiness and togetherness.\n\n"
                                                                    "– Team RV Salon 💇‍♀️💇‍♂️",
                                                              );
                                                            },
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Icon(Icons.favorite, size: 16, color: AppColors.white,),
                                                                SizedBox(width: 6),
                                                                const Text(
                                                                  "Send Anniversary Wishes",
                                                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.white),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                ),

                                                // Edit and Delete IconButtons
                                                if(AuthenticationUtils.loggedUser!.user!.role != 0)
                                                  Column(
                                                    children: [
                                                      // Edit IconButton
                                                      ProjectUpdateCustomerPopup(
                                                        customer: customer,
                                                        onPopupClosed: (popupData) async {
                                                          if(popupData.status == BooleanStatus.success){
                                                            await fetchCustomers(context);
                                                          }
                                                        },
                                                      ),
                                                      SizedBox(height: 4),

                                                      // Delete IconButton
                                                      ProjectDeleteCustomerPopup(
                                                        customer: customer,
                                                        onPopupClosed: (popupData) async {
                                                          if(popupData.status == BooleanStatus.success){
                                                            await fetchCustomers(context);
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
                                  },
                                ),

                                // Bottom spacing
                                SizedBox(height: 20),
                              ],
                            ),
                          )
                      )
                          : Center(
                        child: Padding(
                          padding: edge_insets_30,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: AppColors.grey2.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.people_outline_rounded,
                                  size: 64,
                                  color: AppColors.grey1.withOpacity(0.4),
                                ),
                              ),
                              SizedBox(height: 24),
                              Text(
                                "No customers found",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.grey1,
                                ),
                              ),
                              SizedBox(height: 12),
                              Text(
                                "Get started by adding your first customer",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.grey1.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                          : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            LoadingWidget.loadingWidget(context),
                            SizedBox(height: 20),
                            Text(
                              "Loading customers...",
                              style: TextStyle(
                                color: AppColors.grey1,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),                ],
                  ),
                ))
              ],
            )),
            floatingActionButton: state.projectGetAllCustomersState?.getAllCustomersResponse != null
                ? Container(
              margin: edge_insets_b_50.add(edge_insets_r_16),
              child: ProjectCreateCustomerPopup(
                onPopupClosed: (popupData) async{
                  if(popupData.status == BooleanStatus.success){
                    await fetchCustomers(context);
                  }
                },
              ),
            ) : SizedBox(),
          );
        },
      ),
    );
  }

  @override
  ProjectCustomersScreenCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectCustomersScreenCubit cubit = ProjectCustomersScreenCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}