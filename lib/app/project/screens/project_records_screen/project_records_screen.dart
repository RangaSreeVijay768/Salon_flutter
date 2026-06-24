import 'package:basic/app/core/database/boolean_status.dart';
import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/project/screens/project_customers_screen/project_customers_screen.dart';
import 'package:basic/app/project/screens/project_services_screen/project_services_screen.dart';
import 'package:basic/app/project/screens/projects_employees_screen/projects_employees_screen.dart';
import 'package:basic/app/project/widgets/project_create_record_popup/project_create_record_popup.dart';
import 'package:basic/app/project/widgets/project_delete_record_popup/project_delete_record_popup.dart';
import 'package:basic/app/project/widgets/project_drawer_widget/project_drawer_widget.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_previous_pending_records/project_get_all_previous_pending_records.dart';
import 'package:basic/app/project/widgets/project_get_all_previous_pending_records/project_get_all_previous_pending_records_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_products/project_get_all_products.dart';
import 'package:basic/app/project/widgets/project_get_all_products/project_get_all_products_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_records/project_get_all_records.dart';
import 'package:basic/app/project/widgets/project_get_all_records/project_get_all_records_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services_controller.dart';
import 'package:basic/app/project/widgets/project_get_all_users/project_get_all_users.dart';
import 'package:basic/app/project/widgets/project_get_filtered_records/project_get_filtered_records.dart';
import 'package:basic/app/project/widgets/project_get_filtered_records/project_get_filtered_records_controller.dart';
import 'package:basic/app/project/widgets/project_get_records_by_date/project_get_records_by_date.dart';
import 'package:basic/app/project/widgets/project_get_records_by_date/project_get_records_by_date_controller.dart';
import 'package:basic/app/project/widgets/project_record_details_view/project_record_details_view.dart';
import 'package:basic/app/project/widgets/project_records_filters_sidesheet/project_records_filters_sidesheet.dart';
import 'package:basic/app/project/widgets/project_records_filters_sidesheet/project_records_filters_sidesheet_controller.dart';
import 'package:basic/app/project/widgets/project_records_filters_sidesheet/project_records_filters_sidesheet_cubit.dart';
import 'package:basic/app/project/widgets/project_update_record_popup/project_update_record_popup.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:basic/app/themes/input_styles.dart';
import 'package:basic/app/themes/loading_widget.dart';
import 'package:basic/app/themes/shadows.dart';
import 'package:basic/app/themes/toast.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:side_sheet/side_sheet.dart';
import 'package:url_launcher/url_launcher.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'project_records_screen_controller.dart';
import 'project_records_screen_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectRecordsScreen
    extends
    BaseStatelessWidget<
        ProjectRecordsScreenController,
        ProjectRecordsScreenCubit,
        ProjectRecordsScreenState
    > {
  ProjectRecordsScreen({Key? key, super.controller, super.onStateChanged})
      : super(key: key);
  ProjectGetAllRecordsController projectGetAllRecordsController = ProjectGetAllRecordsController();
  ProjectGetAllCustomersController projectGetAllCustomersController = ProjectGetAllCustomersController();
  ProjectGetAllServicesController projectGetAllServicesController = ProjectGetAllServicesController();
  ProjectGetAllEmployeesController projectGetAllEmployeesController = ProjectGetAllEmployeesController();
  ProjectGetRecordsByDateController projectGetRecordsByDateController = ProjectGetRecordsByDateController();
  ProjectGetFilteredRecordsController projectGetFilteredRecordsController = ProjectGetFilteredRecordsController();
  ProjectRecordsFiltersSidesheetController projectRecordsFiltersSidesheetController = ProjectRecordsFiltersSidesheetController();
  ProjectGetAllProductsController projectGetAllProductsController = ProjectGetAllProductsController();
  ProjectGetAllPreviousPendingRecordsController projectGetAllPreviousPendingRecordsController = ProjectGetAllPreviousPendingRecordsController();

  // In ProjectRecordsScreen class
  Future<void> fetchRecords(
      BuildContext context,
      ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetFilteredRecordsController.getChildCubit().fetchFilteredRecords();
      await getCubit(context).loadFilterPreferences();
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }


  Future<void> fetchPreviousPendingRecords(
      BuildContext context,
      ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetAllPreviousPendingRecordsController
          .getChildCubit()
          .getAllPreviousPendingRecords(
          projectGetAllPreviousPendingRecordsController
              .getChildCubit()
              .createRequestData());
      await getCubit(context).loadFilterPreferences();
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }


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



  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectRecordsScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<ProjectRecordsScreenCubit, ProjectRecordsScreenState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          final hasFilters = state.customerId != null ||
              state.serviceId != null ||
              state.employeeId != null ||
              state.paymentType != null ||
              state.startDate != null ||
              state.endDate != null;
          final DateTime today = DateTime(
            DateTime.now().year,
            DateTime.now().month,
            DateTime.now().day,
          );
          final int todayWishCount =
              state.projectGetAllCustomersState?.getAllCustomersResponse?.customers
                  ?.where((c) =>
              (c.birthDate != null &&
                  c.birthDate!.day == today.day &&
                  c.birthDate!.month == today.month) ||
                  (c.anniversaryDate != null &&
                      c.anniversaryDate!.day == today.day &&
                      c.anniversaryDate!.month == today.month))
                  .length ??
                  0;
          return DefaultTabController(
              length: 2,
              child: Scaffold(
            backgroundColor: AppColors.white,
            appBar: AppBar(
              title: Text("Client Records"),
              // centerTitle: true,
              actions: [
                AuthenticationUtils.loggedUser!.user!.role == 0
                    ? state.projectGetAllCustomersState?.getAllCustomersResponse != null &&
                    state.projectGetAllEmployeesState?.getAllEmployeesResponse != null &&
                    state.projectGetAllServicesState?.getAllServicesResponse != null &&
                    state.projectGetAllUsersState?.getAllUsersResponse != null
                    ? Stack(
            clipBehavior: Clip.none,
              children: [
                TextButton.icon(
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.rainbow2.withOpacity(0.1),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: (){
                    SideSheet.right(
                      width: MediaQuery.sizeOf(context).width,
                      body: ProjectCustomersScreen(),
                      context: context,
                    ).then((_){
                      fetchCustomers(context);
                    });
                  },
                  iconAlignment: IconAlignment.end,
                  label: Text(
                    "Customers",
                    style: TextStyle(
                      color: AppColors.bgPrimary,
                      fontWeight: Fonts.f600,
                      fontSize: 16,
                    ),
                  ),
                  icon: Icon(
                    Icons.person_add_alt,
                    color: AppColors.bgPrimary,
                    size: 22,
                  ),
                ),

                // 🔴 Notification Badge
                if (todayWishCount > 0)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 22,
                        minHeight: 22,
                      ),
                      child: Center(
                        child: Text(
                          todayWishCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ) : SizedBox(
                  height: 15, width: 15, child: CircularProgressIndicator(strokeWidth: 2,),
                )
                    : state.projectGetAllCustomersState?.getAllCustomersResponse != null &&
                    state.projectGetAllEmployeesState?.getAllEmployeesResponse != null &&
                    state.projectGetAllServicesState?.getAllServicesResponse != null &&
                    state.projectGetAllUsersState?.getAllUsersResponse != null
                    ? TextButton.icon(
                  key: ValueKey(hasFilters),
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.rainbow2.withOpacity(0.1),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () async {
                    if (hasFilters) {
                      // Clear filters
                      await getCubit(context).clearFilters();
                      fetchRecords(context);
                    } else {
                      // Show filter side sheet
                      SideSheet.right(
                        context: context,
                        barrierColor: Colors.black.withOpacity(0.3),
                        width: MediaQuery.of(context).size.width * 0.95,
                        body: ProjectRecordsFiltersSidesheet(
                          key: ValueKey(state.projectRecordsFiltersSidesheetState),
                          customers: state.projectGetAllCustomersState!.getAllCustomersResponse!.customers!,
                          services: state.projectGetAllServicesState!.getAllServicesResponse!.services!,
                          employees: state.projectGetAllEmployeesState!.getAllEmployeesResponse!.employees!,
                          users: state.projectGetAllUsersState!.getAllUsersResponse!.users!,
                          onSaved: (){
                            fetchRecords(context);
                          },
                        ),
                      ).then((_){
                      });
                    }
                  },
                  icon: Icon(
                    hasFilters ? Icons.clear : Icons.filter_list,
                    color: AppColors.bgPrimary,
                  ),
                  label: Text(
                    hasFilters ? "Clear Filters" : "Filters",
                    style: TextStyle(
                      color: AppColors.bgPrimary,
                      fontWeight: Fonts.f600,
                      fontSize: 16,
                    ),
                  ),
                )
                    : SizedBox(
                  height: 15, width: 15, child: CircularProgressIndicator(strokeWidth: 2,),
                ),
                SizedBox(width: 10,),
              ],
              bottom: PreferredSize(
                  preferredSize: Size.fromHeight(100),
                  child: Column(
                    children: [
                      Container(
                        // margin: edge_insets_x_16,
                        child: state.projectGetFilteredRecordsState?.getFilteredRecordsResponse != null
                            ? Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              margin: edge_insets_x_16,
                              padding: edge_insets_t_8,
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
                                        decoration: InputStyles.formTemplateInput(hintText: "Search by customer name or contact..."),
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
                                        fetchRecords(context);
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
                          ],
                        )
                            : SizedBox(),
                      ),
                      TabBar(
                        tabs: [
                          Tab(text: "Records"),
                          Tab(text: "Previous Pending"),
                        ],
                        labelColor: AppColors.bgPrimary,
                        unselectedLabelColor: AppColors.grey6,
                        indicatorColor: AppColors.bgPrimary,
                        labelStyle: TextStyle(fontWeight: Fonts.f600, fontSize: 16),
                        onTap: (index) {
                          if (index == 0) {
                            fetchRecords(context);
                          } else if (index == 1) {
                            fetchPreviousPendingRecords(context);
                          }
                        },
                      ),
                    ],
                  )
              ),
            ),
            drawer: AuthenticationUtils.loggedUser!.user!.role == 0 ? ProjectDrawerWidget() : null,
            body: SafeArea(child: Column(
              children: [
                ProjectGetFilteredRecords(
                  controller: projectGetFilteredRecordsController,
                  onStateChanged: (projectGetFilteredRecordsState) {
                    getCubit(context).emitState(
                      state.copyWith(
                        projectGetFilteredRecordsState: projectGetFilteredRecordsState,
                      ),
                    );
                  },
                ),
                if(state.projectGetFilteredRecordsState?.getFilteredRecordsResponse != null)
                  ProjectGetAllPreviousPendingRecords(
                    controller: projectGetAllPreviousPendingRecordsController,
                    onStateChanged: (projectGetAllPreviousPendingRecordsState){
                      getCubit(context).emitState(state.copyWith(
                          projectGetAllPreviousPendingRecordsState: projectGetAllPreviousPendingRecordsState
                      ));
                    },
                  ),
                if(state.projectGetAllPreviousPendingRecordsState?.getAllPreviousPendingRecordsResponse != null)
                  ProjectGetAllCustomers(
                    controller: projectGetAllCustomersController,
                    onStateChanged: (projectGetAllCustomersState){
                      getCubit(context).emitState(state.copyWith(projectGetAllCustomersState: projectGetAllCustomersState));
                    },
                  ),
                if(state.projectGetAllCustomersState?.getAllCustomersResponse != null)
                  ProjectGetAllServices(
                    controller: projectGetAllServicesController,
                    onStateChanged: (projectGetAllServicesState){
                      getCubit(context).emitState(state.copyWith(projectGetAllServicesState: projectGetAllServicesState));
                    },
                  ),
                if(state.projectGetAllServicesState?.getAllServicesResponse != null)
                  ProjectGetAllEmployees(
                    controller: projectGetAllEmployeesController,
                    onStateChanged: (projectGetAllEmployeesState){
                      getCubit(context).emitState(state.copyWith(projectGetAllEmployeesState: projectGetAllEmployeesState));
                    },
                  ),
                if(state.projectGetAllEmployeesState?.getAllEmployeesResponse != null)
                  ProjectGetAllUsers(
                    onStateChanged: (projectGetAllUsersState){
                      getCubit(context).emitState(state.copyWith(projectGetAllUsersState: projectGetAllUsersState));
                    },
                  ),
                if(state.projectGetAllUsersState?.getAllUsersResponse != null)
                  ProjectGetAllProducts(
                    onStateChanged: (projectGetAllProductsState){
                      getCubit(context).emitState(state.copyWith(projectGetAllProductsState: projectGetAllProductsState));
                    },
                  ),

                Expanded(child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          state.projectGetFilteredRecordsState?.getFilteredRecordsResponse != null
                              ? state.projectGetFilteredRecordsState!.getFilteredRecordsResponse!.records!.isNotEmpty
                              ? ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: state.projectGetFilteredRecordsState!.getFilteredRecordsResponse!.records!
                                  .where((record) => state.searchText == null ||
                                  state.searchText!.isEmpty ||
                                  record.customer!.name!.toLowerCase().contains(state.searchText!.toLowerCase()) ||
                                  (record.customer!.contact != null &&
                                  record.customer!.contact!.isNotEmpty &&
                                  record.customer!.contact!
                                      .toLowerCase()
                                      .contains(state.searchText!.toLowerCase()))).length,
                              itemBuilder: (context, index) {
                                final filteredRecords = state.projectGetFilteredRecordsState!.getFilteredRecordsResponse!.records!
                                    .where((record) => state.searchText == null ||
                                    state.searchText!.isEmpty ||
                                    record.customer!.name!.toLowerCase().contains(state.searchText!.toLowerCase()) ||
                                    (record.customer!.contact != null &&
                                        record.customer!.contact!.isNotEmpty &&
                                        record.customer!.contact!
                                            .toLowerCase()
                                            .contains(state.searchText!.toLowerCase())))
                                    .toList();
                                final record = filteredRecords[index];

                                return Container(
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                      borderRadius: borderRadius.br_16,
                                      color: Colors.white,
                                      boxShadow: [
                                        shadows.bs_primary,
                                      ],
                                      border: borders.b_1px_bgPrimary03
                                  ),
                                  child: ClipRRect(
                                    borderRadius: borderRadius.br_16,
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (context) => ProjectRecordDetailsView(record: record),
                                            );
                                          },
                                          splashColor: AppColors.bgPrimary01,
                                          highlightColor: AppColors.transparent,
                                          child: Container(
                                            padding: edge_insets_x_16_y_12,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                // Header row with customer name + date
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                        record.customer!.name.toString(),
                                                        style: TextStyle(
                                                          fontSize: Fonts.fontSize18,
                                                          fontWeight: Fonts.f700,
                                                          color: AppColors.textHeading,
                                                        ),
                                                        maxLines: 2,
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),

                                                    SizedBox(width: 10),
                                                    if (AuthenticationUtils.loggedUser!.user!.role != 0 ||
                                                        AuthenticationUtils.loggedUser!.user!.id == record.createdBy!.id)
                                                      Container(
                                                        child: state.projectGetAllCustomersState?.getAllCustomersResponse != null &&
                                                            state.projectGetAllEmployeesState?.getAllEmployeesResponse != null &&
                                                            state.projectGetAllServicesState?.getAllServicesResponse != null &&
                                                            state.projectGetAllUsersState?.getAllUsersResponse != null &&
                                                            state.projectGetAllProductsState?.getAllProductsResponse != null
                                                            ? ProjectUpdateRecordPopup(
                                                          record: record,
                                                          customers: state.projectGetAllCustomersState!
                                                              .getAllCustomersResponse!
                                                              .customers!,
                                                          services: state.projectGetAllServicesState!
                                                              .getAllServicesResponse!
                                                              .services!,
                                                          employees: state.projectGetAllEmployeesState!
                                                              .getAllEmployeesResponse!
                                                              .employees!,
                                                          products: state.projectGetAllProductsState!.getAllProductsResponse!.products!,
                                                          onPopupClosed: (popupData) async {
                                                            if (popupData.status == BooleanStatus.success) {
                                                              fetchRecords(context);
                                                            }
                                                          },
                                                        )
                                                            : SizedBox(
                                                          height: 20, width: 20,
                                                          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.bgPrimary,),
                                                        ),
                                                      ),
                                                    SizedBox(width: 8),
                                                    if (AuthenticationUtils.loggedUser!.user!.role != 0 ||
                                                        AuthenticationUtils.loggedUser!.user!.id == record.createdBy!.id)
                                                      ProjectDeleteRecordPopup(
                                                        record: record,
                                                        onPopupClosed: (popupData) async {
                                                          if (popupData.status == BooleanStatus.success) {
                                                            fetchRecords(context);
                                                          }
                                                        },
                                                      ),
                                                  ],
                                                ),

                                                SizedBox(height: 16),
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    // Service Column
                                                    Row(
                                                      children: [
                                                        Container(
                                                          padding: edge_insets_6,
                                                          decoration: BoxDecoration(
                                                            color: AppColors.bgPrimary01,
                                                            shape: BoxShape.circle,
                                                          ),
                                                          child: Icon(Icons.currency_rupee, size: 18, color: AppColors.blueAccent),
                                                        ),
                                                        SizedBox(width: 12),
                                                        Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text("Payment",
                                                                style: TextStyle(fontSize: Fonts.fontSize12, color: AppColors.grey6)),
                                                            SizedBox(height: 2),
                                                            Text(
                                                              record.paymentStatus!.toLowerCase() == 'paid'
                                                                  ? record.paymentType!.toUpperCase()
                                                                  : record.paymentStatus!,
                                                              style: TextStyle(
                                                                fontSize: Fonts.fontSize15,
                                                                fontWeight: FontWeight.w500,
                                                                color: record.paymentStatus!.toLowerCase() == 'paid'
                                                                    ? AppColors.green
                                                                    : AppColors.red,
                                                              ),
                                                            ),

                                                            // ⭐ ADDED — SERVICE TOTAL (record.amount)
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(width: 12,),


                                                    Expanded(
                                                      flex: 1,
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Container(
                                                                padding: edge_insets_6,
                                                                decoration: BoxDecoration(
                                                                  color: AppColors.bgPrimary01,
                                                                  shape: BoxShape.circle,
                                                                ),
                                                                child: Icon(Icons.design_services, size: 18, color: AppColors.blueAccent),
                                                              ),
                                                              SizedBox(width: 12),
                                                              Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  Text("Service",
                                                                      style: TextStyle(fontSize: Fonts.fontSize12, color: AppColors.grey6)),
                                                                  SizedBox(height: 2),
                                                                  SizedBox(
                                                                    width: MediaQuery.of(context).size.width * 0.28,
                                                                    child: Text(
                                                                      record.service!.map((s) => s.name).join(', '),
                                                                      style: TextStyle(
                                                                        fontSize: Fonts.fontSize15,
                                                                        fontWeight: FontWeight.w500,
                                                                        color: AppColors.textHeading,
                                                                      ),
                                                                      maxLines: 2,
                                                                      overflow: TextOverflow.ellipsis,
                                                                    ),
                                                                  )
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                          Text(
                                                            "₹${record.amount!.toStringAsFixed(0)}",
                                                            style: TextStyle(
                                                              fontSize: Fonts.fontSize16,
                                                              fontWeight: Fonts.f500,
                                                              color: AppColors.blueAccent,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),

                                                SizedBox(height: 10),
                                                if (record.product != null && record.product!.isNotEmpty)
                                                  Builder(builder: (context) {
                                                    final totalQty = record.product!
                                                        .map((p) => (p.quantity ?? 0).toInt())
                                                        .fold(0, (sum, q) => sum + q);

                                                    final totalAmount = record.product!
                                                        .map((p) => (p.price ?? 0) * (p.quantity ?? 0))
                                                        .fold(0.0, (sum, amt) => sum + amt);

                                                    return Row(
                                                      children: [
                                                        Container(
                                                          padding: edge_insets_6,
                                                          decoration: BoxDecoration(
                                                            color: AppColors.bgPrimary01,
                                                            shape: BoxShape.circle,
                                                          ),
                                                          child: Icon(Icons.shopping_bag, size: 18, color: AppColors.blueAccent),
                                                        ),
                                                        SizedBox(width: 12),
                                                        Expanded(child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text("Products",
                                                                style: TextStyle(fontSize: Fonts.fontSize12, color: AppColors.grey6)),
                                                            SizedBox(height: 2),
                                                            Text(
                                                              "Total: $totalQty products – ₹${totalAmount.toStringAsFixed(0)}",
                                                              style: TextStyle(
                                                                fontSize: Fonts.fontSize14,
                                                                fontWeight: Fonts.f500,
                                                                color: AppColors.textHeading,
                                                              ),
                                                            ),
                                                          ],
                                                        )),
                                                        Text(
                                                          "₹${totalAmount.toStringAsFixed(0)}",
                                                          style: TextStyle(
                                                            fontSize: Fonts.fontSize16,
                                                            fontWeight: Fonts.f500,
                                                            color: AppColors.blueAccent,
                                                          ),
                                                        )
                                                      ],
                                                    );
                                                  }),

                                                SizedBox(height: 10),
                                                Divider(height: 1, thickness: 1, color: AppColors.grey1),
                                                SizedBox(height: 4),

                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Icon(Icons.contact_page_outlined, size: 20, color: AppColors.blueAccent),
                                                        SizedBox(width: 6),
                                                        Text(
                                                          record.customer!.contact!.isNotEmpty
                                                              ? (record.customer!.contact!.startsWith('91')
                                                              ? record.customer!.contact!.substring(2)
                                                              : record.customer!.contact!)
                                                              : "No Contact",
                                                          style: TextStyle(
                                                            fontSize: Fonts.fontSize13,
                                                            fontWeight: Fonts.f500,
                                                            color: AppColors.textHeading,
                                                          ),
                                                        ),
                                                        if (record.customer!.contact!.isNotEmpty)
                                                          IconButton(
                                                            style: IconButton.styleFrom(backgroundColor: AppColors.bgPrimary01),
                                                            onPressed: () {
                                                              getCubit(context).launchCall(record.customer!.contact!);
                                                            },
                                                            icon: Icon(Icons.call, size: 20),
                                                          ),
                                                        if (record.customer!.contact!.isNotEmpty)
                                                          IconButton(
                                                            style: IconButton.styleFrom(backgroundColor: AppColors.bgPrimary01),
                                                            onPressed: () async{
                                                              final msg = await getCubit(context).buildWhatsappMessage(record);
                                                              await getCubit(context).launchWhatsapp(record.customer!.contact!, msg);
                                                            },
                                                            icon: FaIcon(FontAwesomeIcons.whatsapp,
                                                                size: 23, color: AppColors.bgPrimary),
                                                          ),
                                                      ],
                                                    ),

                                                    // ⭐ ADDED — GRAND TOTAL = service + product
                                                    Builder(builder: (context) {
                                                      final productTotal = record.product!
                                                          .map((p) => (p.price ?? 0) * (p.quantity ?? 0))
                                                          .fold(0.0, (sum, amt) => sum + amt);

                                                      final grandTotal = (record.amount ?? 0) + productTotal;

                                                      return Container(
                                                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                        decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(12),
                                                            border: borders.b_1px_bgPrimary),
                                                        child: Row(
                                                          children: [
                                                            Icon(Icons.currency_rupee, size: 18, color: AppColors.bgPrimary),
                                                            SizedBox(width: 3),
                                                            Text(
                                                              grandTotal % 1 == 0
                                                                  ? grandTotal.toInt().toString()
                                                                  : grandTotal.toStringAsFixed(0),
                                                              style: TextStyle(
                                                                fontSize: Fonts.fontSize18,
                                                                fontWeight: Fonts.f700,
                                                                color: AppColors.warningDark,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          )

                                      ),
                                    ),
                                  ),
                                );
                              }
                          )
                              : Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 52,),
                                Icon(
                                  Icons.inbox_outlined,
                                  size: 64,
                                  color: AppColors.grey4,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  "No records found",
                                  style: TextStyle(
                                    fontSize: Fonts.fontSize16,
                                    color: AppColors.grey6,
                                  ),
                                ),
                              ],
                            ),
                          )
                              : Center(child: LoadingWidget.loadingWidget(context)),
                          SizedBox(height: 150,)
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          state.projectGetAllPreviousPendingRecordsState?.getAllPreviousPendingRecordsResponse != null
                              ? () {
                            final pendingRecords = state.projectGetAllPreviousPendingRecordsState!.getAllPreviousPendingRecordsResponse!.records!
                                .where((record) => state.searchText == null ||
                                state.searchText!.isEmpty ||
                                record.customer!.name!.toLowerCase().contains(state.searchText!.toLowerCase()))
                                .toList();

                            if (pendingRecords.isEmpty) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 52),
                                    Icon(Icons.inbox_outlined, size: 64, color: AppColors.grey4),
                                    SizedBox(height: 16),
                                    Text("No previous pending records", style: TextStyle(fontSize: Fonts.fontSize16, color: AppColors.grey6)),
                                  ],
                                ),
                              );
                            }

                            return ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: pendingRecords.length,
                              itemBuilder: (context, index) {
                                final record = pendingRecords[index];

                                // Reusing the exact same card UI as the first tab
                                return Container(
                                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                      borderRadius: borderRadius.br_16,
                                      color: Colors.white,
                                      boxShadow: [shadows.bs_primary],
                                      border: borders.b_1px_bgPrimary03
                                  ),
                                  child: ClipRRect(
                                    borderRadius: borderRadius.br_16,
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) => ProjectRecordDetailsView(record: record),
                                          );
                                        },
                                        splashColor: AppColors.bgPrimary01,
                                        highlightColor: AppColors.transparent,
                                        child: Container(
                                          padding: edge_insets_x_16_y_12,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                      record.customer!.name.toString(),
                                                      style: TextStyle(
                                                        fontSize: Fonts.fontSize18,
                                                        fontWeight: Fonts.f700,
                                                        color: AppColors.textHeading,
                                                      ),
                                                      maxLines: 2,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  SizedBox(width: 10),
                                                  if (AuthenticationUtils.loggedUser!.user!.role != 0 ||
                                                      AuthenticationUtils.loggedUser!.user!.id == record.createdBy!.id)
                                                    Container(
                                                      child: state.projectGetAllCustomersState?.getAllCustomersResponse != null &&
                                                          state.projectGetAllEmployeesState?.getAllEmployeesResponse != null &&
                                                          state.projectGetAllServicesState?.getAllServicesResponse != null &&
                                                          state.projectGetAllUsersState?.getAllUsersResponse != null &&
                                                          state.projectGetAllProductsState?.getAllProductsResponse != null
                                                          ? ProjectUpdateRecordPopup(
                                                        record: record,
                                                        customers: state.projectGetAllCustomersState!.getAllCustomersResponse!.customers!,
                                                        services: state.projectGetAllServicesState!.getAllServicesResponse!.services!,
                                                        employees: state.projectGetAllEmployeesState!.getAllEmployeesResponse!.employees!,
                                                        products: state.projectGetAllProductsState!.getAllProductsResponse!.products!,
                                                        onPopupClosed: (popupData) async {
                                                          if (popupData.status == BooleanStatus.success) {
                                                            fetchPreviousPendingRecords(context);
                                                          }
                                                        },
                                                      )
                                                          : SizedBox(
                                                        height: 20, width: 20,
                                                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.bgPrimary,),
                                                      ),
                                                    ),
                                                  SizedBox(width: 8),
                                                  if (AuthenticationUtils.loggedUser!.user!.role != 0 ||
                                                      AuthenticationUtils.loggedUser!.user!.id == record.createdBy!.id)
                                                    ProjectDeleteRecordPopup(
                                                      record: record,
                                                      onPopupClosed: (popupData) async {
                                                        if (popupData.status == BooleanStatus.success) {
                                                          fetchPreviousPendingRecords(context);
                                                        }
                                                      },
                                                    ),
                                                ],
                                              ),

                                              SizedBox(height: 16),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  // Service Column
                                                  Row(
                                                    children: [
                                                      Container(
                                                        padding: edge_insets_6,
                                                        decoration: BoxDecoration(
                                                          color: AppColors.bgPrimary01,
                                                          shape: BoxShape.circle,
                                                        ),
                                                        child: Icon(Icons.currency_rupee, size: 18, color: AppColors.blueAccent),
                                                      ),
                                                      SizedBox(width: 12),
                                                      Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text("Payment",
                                                              style: TextStyle(fontSize: Fonts.fontSize12, color: AppColors.grey6)),
                                                          SizedBox(height: 2),
                                                          Text(
                                                            record.paymentStatus!.toLowerCase() == 'paid'
                                                                ? record.paymentType!.toUpperCase()
                                                                : record.paymentStatus!,
                                                            style: TextStyle(
                                                              fontSize: Fonts.fontSize15,
                                                              fontWeight: FontWeight.w500,
                                                              color: record.paymentStatus!.toLowerCase() == 'paid'
                                                                  ? AppColors.green
                                                                  : AppColors.red,
                                                            ),
                                                          ),

                                                          // ⭐ ADDED — SERVICE TOTAL (record.amount)
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(width: 12,),


                                                  Expanded(
                                                    flex: 1,
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Container(
                                                              padding: edge_insets_6,
                                                              decoration: BoxDecoration(
                                                                color: AppColors.bgPrimary01,
                                                                shape: BoxShape.circle,
                                                              ),
                                                              child: Icon(Icons.design_services, size: 18, color: AppColors.blueAccent),
                                                            ),
                                                            SizedBox(width: 12),
                                                            Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text("Service",
                                                                    style: TextStyle(fontSize: Fonts.fontSize12, color: AppColors.grey6)),
                                                                SizedBox(height: 2),
                                                                SizedBox(
                                                                  width: MediaQuery.of(context).size.width * 0.28,
                                                                  child: Text(
                                                                    record.service!.map((s) => s.name).join(', '),
                                                                    style: TextStyle(
                                                                      fontSize: Fonts.fontSize15,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: AppColors.textHeading,
                                                                    ),
                                                                    maxLines: 2,
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                        Text(
                                                          "₹${record.amount!.toStringAsFixed(0)}",
                                                          style: TextStyle(
                                                            fontSize: Fonts.fontSize16,
                                                            fontWeight: Fonts.f500,
                                                            color: AppColors.blueAccent,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),

                                              SizedBox(height: 10),
                                              if (record.product != null && record.product!.isNotEmpty)
                                                Builder(builder: (context) {
                                                  final totalQty = record.product!
                                                      .map((p) => (p.quantity ?? 0).toInt())
                                                      .fold(0, (sum, q) => sum + q);

                                                  final totalAmount = record.product!
                                                      .map((p) => (p.price ?? 0) * (p.quantity ?? 0))
                                                      .fold(0.0, (sum, amt) => sum + amt);

                                                  return Row(
                                                    children: [
                                                      Container(
                                                        padding: edge_insets_6,
                                                        decoration: BoxDecoration(
                                                          color: AppColors.bgPrimary01,
                                                          shape: BoxShape.circle,
                                                        ),
                                                        child: Icon(Icons.shopping_bag, size: 18, color: AppColors.blueAccent),
                                                      ),
                                                      SizedBox(width: 12),
                                                      Expanded(child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text("Products",
                                                              style: TextStyle(fontSize: Fonts.fontSize12, color: AppColors.grey6)),
                                                          SizedBox(height: 2),
                                                          Text(
                                                            "Total: $totalQty products – ₹${totalAmount.toStringAsFixed(0)}",
                                                            style: TextStyle(
                                                              fontSize: Fonts.fontSize14,
                                                              fontWeight: Fonts.f500,
                                                              color: AppColors.textHeading,
                                                            ),
                                                          ),
                                                        ],
                                                      )),
                                                      Text(
                                                        "₹${totalAmount.toStringAsFixed(0)}",
                                                        style: TextStyle(
                                                          fontSize: Fonts.fontSize16,
                                                          fontWeight: Fonts.f500,
                                                          color: AppColors.blueAccent,
                                                        ),
                                                      )
                                                    ],
                                                  );
                                                }),

                                              SizedBox(height: 10),
                                              Divider(height: 1, thickness: 1, color: AppColors.grey1),
                                              SizedBox(height: 4),

                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Icon(Icons.contact_page_outlined, size: 20, color: AppColors.blueAccent),
                                                      SizedBox(width: 6),
                                                      Text(
                                                        record.customer!.contact!.isNotEmpty
                                                            ? (record.customer!.contact!.startsWith('91')
                                                            ? record.customer!.contact!.substring(2)
                                                            : record.customer!.contact!)
                                                            : "No Contact",
                                                        style: TextStyle(
                                                          fontSize: Fonts.fontSize13,
                                                          fontWeight: Fonts.f500,
                                                          color: AppColors.textHeading,
                                                        ),
                                                      ),
                                                      if (record.customer!.contact!.isNotEmpty)
                                                        IconButton(
                                                          style: IconButton.styleFrom(backgroundColor: AppColors.bgPrimary01),
                                                          onPressed: () {
                                                            getCubit(context).launchCall(record.customer!.contact!);
                                                          },
                                                          icon: Icon(Icons.call, size: 20),
                                                        ),
                                                      if (record.customer!.contact!.isNotEmpty)
                                                        IconButton(
                                                          style: IconButton.styleFrom(backgroundColor: AppColors.bgPrimary01),
                                                          onPressed: () async{
                                                            final msg = await getCubit(context).buildWhatsappMessage(record);
                                                            await getCubit(context).launchWhatsapp(record.customer!.contact!, msg);
                                                          },
                                                          icon: FaIcon(FontAwesomeIcons.whatsapp,
                                                              size: 23, color: AppColors.bgPrimary),
                                                        ),
                                                    ],
                                                  ),

                                                  // ⭐ ADDED — GRAND TOTAL = service + product
                                                  Builder(builder: (context) {
                                                    final productTotal = record.product!
                                                        .map((p) => (p.price ?? 0) * (p.quantity ?? 0))
                                                        .fold(0.0, (sum, amt) => sum + amt);

                                                    final grandTotal = (record.amount ?? 0) + productTotal;

                                                    return Container(
                                                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(12),
                                                          border: borders.b_1px_bgPrimary),
                                                      child: Row(
                                                        children: [
                                                          Icon(Icons.currency_rupee, size: 18, color: AppColors.bgPrimary),
                                                          SizedBox(width: 3),
                                                          Text(
                                                            grandTotal % 1 == 0
                                                                ? grandTotal.toInt().toString()
                                                                : grandTotal.toStringAsFixed(0),
                                                            style: TextStyle(
                                                              fontSize: Fonts.fontSize18,
                                                              fontWeight: Fonts.f700,
                                                              color: AppColors.warningDark,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }),
                                                ],
                                              ),                                        ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }()
                              : Center(child: LoadingWidget.loadingWidget(context)),
                          SizedBox(height: 150),
                        ],
                      ),
                    ),
                  ],
                ))
              ],
            )),
            floatingActionButton: Container(
              margin: edge_insets_y_24,
              padding: edge_insets_x_16,
              child: state.projectGetAllCustomersState?.getAllCustomersResponse != null && state.projectGetAllEmployeesState?.getAllEmployeesResponse != null && state.projectGetAllServicesState?.getAllServicesResponse != null && state.projectGetAllProductsState?.getAllProductsResponse != null
                  ? ProjectCreateRecordPopup(
                customers: state.projectGetAllCustomersState!.getAllCustomersResponse!.customers!,
                services: state.projectGetAllServicesState!.getAllServicesResponse!.services!,
                employees: state.projectGetAllEmployeesState!.getAllEmployeesResponse!.employees!,
                products: state.projectGetAllProductsState!.getAllProductsResponse!.products!,
                onPopupClosed: (popupData) async{
                  if(popupData.status == BooleanStatus.success){
                    fetchRecords(context);
                  }
                },
              )
                  : FloatingActionButton(
                onPressed: () {
                },
                backgroundColor: AppColors.rainbow2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          )
          );
        },
      ),
    );
  }



  @override
  ProjectRecordsScreenCubit createCubitAndAssignToController(
      BuildContext context,
      ) {
    ProjectRecordsScreenCubit cubit = ProjectRecordsScreenCubit(
      context: context,
    );
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}