import 'package:basic/app/project/models/records_models.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:basic/app/themes/shadows.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_record_details_view_controller.dart';
import 'project_record_details_view_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectRecordDetailsView
    extends BaseStatelessWidget<ProjectRecordDetailsViewController,
        ProjectRecordDetailsViewCubit,
        ProjectRecordDetailsViewState> {
  Records record;
  ProjectRecordDetailsView({Key? key, super.controller, super.onStateChanged, required this.record})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectRecordDetailsViewCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectRecordDetailsViewCubit,
          ProjectRecordDetailsViewState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: edge_insets_16,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: borderRadius.br_20,
                boxShadow: [
                  shadows.bs_primary,
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Container(
                    padding: edge_insets_20,
                    decoration: BoxDecoration(
                      color: AppColors.bgPrimary,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.receipt_long,
                            color: AppColors.blueAccent,
                            size: 28,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Record Details",
                                style: TextStyle(
                                  fontSize: Fonts.fontSize20,
                                  fontWeight: Fonts.f700,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Booking Information",
                                style: TextStyle(
                                  fontSize: Fonts.fontSize14,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(Icons.close, color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  // Content
                  Expanded(child: SingleChildScrollView(
                    padding: edge_insets_16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Customer Information
                        _buildDetailSection(
                          icon: Icons.person_outline,
                          title: "Customer Information",
                          children: [
                            _buildDetailRow(
                              label: "Name",
                              value: record.customer?.name ?? "N/A",
                              isImportant: true,
                            ),
                            _buildDetailRow(
                              label: "Contact",
                              value: record.customer?.contact ?? "N/A",
                            ),
                          ],
                        ),

                        SizedBox(height: 12),
                        Divider(height: 1,),
                        SizedBox(height: 12),

                        // Service Information
                        _buildDetailSection(
                          icon: Icons.design_services,
                          title: "Service Details",
                          children: [
                            _buildDetailRow(
                              label: "Service",
                              value: record.service?.map((s) => s.name).join(',').toString() ?? "N/A",
                              isImportant: true,
                            ),
                            _buildDetailRow(
                              label: "Done By (Staff)",
                              value: record.employee?.map((e) => e.name).join(',').toString()  ?? "N/A",
                            ),
                            _buildDetailRow(
                              label: "Amount",
                              value: "₹${record.amount?.toStringAsFixed(2) ?? '0.00'}",
                              valueColor: AppColors.warningDark,
                              isImportant: true,
                            ),
                          ],
                        ),



                        SizedBox(height: 12),
                        Divider(height: 1,),
                        SizedBox(height: 12),

                        if (record.product != null && record.product!.isNotEmpty)
                          _buildDetailSection(
                            icon: Icons.shopping_bag,
                            title: "Products",
                            children: [
                              // Product Table
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: borderRadius.br_12,
                                  border: Border.all(
                                    color: AppColors.grey3.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    // Table Header
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                      decoration: BoxDecoration(
                                        color: AppColors.bgPrimary01.withOpacity(0.08),
                                        border: Border(bottom: BorderSide(
                                          color: AppColors.grey3.withOpacity(0.3),
                                          width: 1,
                                        )),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Text(
                                              "PRODUCT",
                                              style: TextStyle(
                                                fontSize: Fonts.fontSize13,
                                                fontWeight: Fonts.f600,
                                                color: AppColors.textHeading,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "QTY",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: Fonts.fontSize13,
                                                fontWeight: Fonts.f600,
                                                color: AppColors.textHeading,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "TOTAL",
                                              textAlign: TextAlign.right,
                                              style: TextStyle(
                                                fontSize: Fonts.fontSize13,
                                                fontWeight: Fonts.f600,
                                                color: AppColors.textHeading,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Table Rows
                                    ...record.product!.asMap().entries.map((entry) {
                                      final index = entry.key;
                                      final p = entry.value;
                                      final productTotal = (p.price ?? 0) * (p.quantity ?? 0);

                                      return Container(
                                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: index.isEven ? Colors.white : AppColors.grey1.withOpacity(0.1),
                                          border: index < record.product!.length - 1 ? Border(bottom: BorderSide(
                                            color: AppColors.grey3.withOpacity(0.15),
                                            width: 1,
                                          )) : null,
                                        ),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // Product Name Column
                                            Expanded(
                                              flex: 2,
                                              child: Text(
                                                p.name ?? "Unnamed Product",
                                                style: TextStyle(
                                                  fontSize: Fonts.fontSize14,
                                                  fontWeight: Fonts.f500,
                                                  color: AppColors.textHeading,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),

                                            // Quantity Column
                                            Expanded(
                                              child: Container(
                                                alignment: Alignment.center,
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.blueAccent.withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: Text(
                                                    "×${p.quantity?.toString() ?? "1"}",
                                                    style: TextStyle(
                                                      fontSize: Fonts.fontSize13,
                                                      fontWeight: Fonts.f600,
                                                      color: AppColors.blueAccent,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),


                                            // Total Column
                                            Expanded(
                                              child: Container(
                                                alignment: Alignment.centerRight,
                                                child: Text(
                                                  "₹${productTotal.toStringAsFixed(2)}",
                                                  style: TextStyle(
                                                    fontSize: Fonts.fontSize14,
                                                    fontWeight: Fonts.f600,
                                                    color: AppColors.warningDark,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ],
                                ),
                              ),

                              // Optional: Add a summary card below the table
                              if (record.product!.length > 1) ...[
                                SizedBox(height: 8),
                                Container(
                                  padding: edge_insets_x_12_y_8,
                                  decoration: BoxDecoration(
                                    color: AppColors.blueAccent.withOpacity(0.05),
                                    borderRadius: borderRadius.br_12,
                                    border: Border.all(
                                      color: AppColors.blueAccent.withOpacity(0.1),
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Summary",
                                            style: TextStyle(
                                              fontSize: Fonts.fontSize13,
                                              fontWeight: Fonts.f600,
                                              color: AppColors.textHeading,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            "${record.product!.length} ${record.product!.length == 1 ? 'item' : 'items'}",
                                            style: TextStyle(
                                              fontSize: Fonts.fontSize12,
                                              color: AppColors.grey6,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            "Products Total",
                                            style: TextStyle(
                                              fontSize: Fonts.fontSize13,
                                              color: AppColors.grey6,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            "₹${record.product!.fold<double>(0, (sum, p) => sum + ((p.price ?? 0) * (p.quantity ?? 0))).toStringAsFixed(2)}",
                                            style: TextStyle(
                                              fontSize: Fonts.fontSize16,
                                              fontWeight: Fonts.f700,
                                              color: AppColors.warningDark,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        SizedBox(height: 12),
                        Divider(height: 1,),
                        SizedBox(height: 12),

                        // Booking Information
                        _buildDetailSection(
                          icon: Icons.calendar_today,
                          title: "Booking Information",
                          children: [
                            _buildDetailRow(
                              label: "Date",
                              value: _formatDate(record.date),
                            ),
                            _buildDetailRow(
                              label: "Time",
                              value: _formatTime(record.createdAt),
                            ),
                            _buildDetailRow(
                              label: "Payment Type",
                              value: record.paymentType?.toUpperCase() ?? "N/A",
                              valueColor: record.paymentStatus?.toLowerCase() == 'paid'
                                  ? AppColors.green
                                  : AppColors.red,
                            ),
                            _buildDetailRow(
                              label: "Payment Status",
                              value: record.paymentStatus?.toUpperCase() ?? "N/A",
                              valueColor: record.paymentStatus?.toLowerCase() == 'paid'
                                  ? AppColors.green
                                  : AppColors.red,
                              isImportant: true,
                            ),
                          ],
                        ),

                        SizedBox(height: 12),
                        Divider(height: 1,),
                        SizedBox(height: 12),

                        // Record Metadata
                        _buildDetailSection(
                          icon: Icons.info_outline,
                          title: "Record Information",
                          children: [
                            _buildDetailRow(
                              label: "Created By",
                              value: record.createdBy?.name ?? "N/A",
                            ),
                            _buildDetailRow(
                              label: "Created At",
                              value: _formatDateTime(record.createdAt),
                            ),
                            if (record.updatedAt != null)
                              _buildDetailRow(
                                label: "Last Updated",
                                value: _formatDateTime(record.updatedAt!),
                              ),
                          ],
                        ),

                      ],
                    ),
                  )),

                  SizedBox(height: 20),


                  // Action Buttons
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0), // add some spacing from bottom
                      child: SizedBox(
                        width: double.infinity, // make button take full width, optional
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.blueAccent,
                            padding: const EdgeInsets.symmetric(vertical: 12), // adjust as needed
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12), // same as before
                            ),
                          ),
                          child: Text(
                            "Close",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )

                ],
              ),
            ),
          );
          },
      ),
    );
  }


  Widget _buildDetailSection({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: edge_insets_8,
              decoration: BoxDecoration(
                color: AppColors.bgPrimary01,
                borderRadius: borderRadius.br_8,
              ),
              child: Icon(icon, size: 20, color: AppColors.blueAccent),
            ),
            SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: Fonts.fontSize16,
                fontWeight: Fonts.f600,
                color: AppColors.textHeading,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    Color? valueColor,
    bool isImportant = false,
  }) {
    return Padding(
      padding: edge_insets_y_4,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: Fonts.fontSize14,
                color: AppColors.grey6,
                fontWeight: Fonts.f500,
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontSize: isImportant ? Fonts.fontSize15 : Fonts.fontSize14,
                color: valueColor ?? AppColors.textHeading,
                fontWeight: isImportant ? Fonts.f600 : Fonts.f400,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "N/A";
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }

  String _formatTime(DateTime? dateTime) {
    if (dateTime == null) return "N/A";
    return "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
  }

  String _formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return "N/A";
    return "${_formatDate(dateTime)} at ${_formatTime(dateTime)}";
  }

  @override
  ProjectRecordDetailsViewCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectRecordDetailsViewCubit cubit = ProjectRecordDetailsViewCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
