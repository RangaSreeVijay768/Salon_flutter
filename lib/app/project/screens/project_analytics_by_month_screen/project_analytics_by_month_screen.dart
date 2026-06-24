import 'dart:math' as Math;
import 'package:basic/app/core/utils/date_time/app_date_time_utils.dart';
import 'package:basic/app/project/models/analytics_models.dart';
import 'package:basic/app/project/widgets/project_get_all_analytics/project_get_all_analytics.dart';
import 'package:basic/app/project/widgets/project_get_all_analytics/project_get_all_analytics_controller.dart';
import 'package:basic/app/themes/fonts.dart';
import 'package:basic/app/themes/loading_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../../themes/app_colors.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'project_analytics_by_month_screen_controller.dart';
import 'project_analytics_by_month_screen_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class ProjectAnalyticsByMonthScreen
    extends BaseStatelessWidget<ProjectAnalyticsByMonthScreenController,
        ProjectAnalyticsByMonthScreenCubit,
        ProjectAnalyticsByMonthScreenState> {
  ProjectAnalyticsByMonthScreen(
      {Key? key, super.controller, super.onStateChanged})
      : super(key: key);
  ProjectGetAllAnalyticsController projectGetAllAnalyticsController = ProjectGetAllAnalyticsController();

  Future<void> fetchRecords(
      BuildContext context, DateTime startDate, DateTime endDate
      ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: LoadingWidget.loadingWidget(context),
      ),
    );

    try {
      await projectGetAllAnalyticsController.getChildCubit().getAllAnalytics(projectGetAllAnalyticsController.getChildCubit().createRequestData(startDate: startDate, endDate: endDate));
    } finally {
      Navigator.of(context).pop(); // hide loader
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProjectAnalyticsByMonthScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          ProjectAnalyticsByMonthScreenCubit,
          ProjectAnalyticsByMonthScreenState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Scaffold(
            backgroundColor: AppColors.white,
            body: SafeArea(child: Container(
              child: Column(
                children: [
                  ProjectGetAllAnalytics(
                    // key: ValueKey("${state.startDate}_${state.endDate}"),
                    startDate: state.startDate!,
                    endDate: state.endDate!,
                    controller: projectGetAllAnalyticsController,
                    onStateChanged: (projectGetAllAnalyticsState){
                      getCubit(context).emitState(state.copyWith(projectGetAllAnalyticsState: projectGetAllAnalyticsState));
                    },
                  ),

                  state.projectGetAllAnalyticsState?.getAllAnalyticsResponse != null
                      ? Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// ---------- KPI Cards ----------
                          _buildSectionTitle("Key Metrics"),
                          const SizedBox(height: 12),
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 3,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.9,
                            children: [
                              _buildEnhancedKpiCard(
                                "Revenue",
                                "₹${state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.kpis!.revenue ?? 0}",
                                Icons.attach_money,
                                Colors.green,
                              ),
                              _buildEnhancedKpiCard(
                                "Bookings",
                                "${state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.kpis!.bookings ?? 0}",
                                Icons.bookmark_added,
                                Colors.blue,
                              ),
                              _buildEnhancedKpiCard(
                                "Top Employee",
                                state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.kpis!.topEmployee ?? "-",
                                Icons.star,
                                Colors.amber,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          /// ---------- Revenue Trend ----------
                          _buildSectionTitle("Revenue Trend"),
                          _buildEnhancedRevenueTrendChart(
                            state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.revenueTrend ?? [],
                          ),
                          const SizedBox(height: 24),

                          _buildSectionTitle("Payment Methods"),
                          _buildEnhancedPieChart(
                            state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.paymentBreakdown ?? [],
                          ),

                          _buildSectionTitle("Top Services"),
                          _buildEnhancedBarChart(
                            state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.topServices ?? [],
                          ),

                          const SizedBox(height: 24),

                          /// ---------- Employee Performance ----------
                          _buildSectionTitle("Employee Performance"),
                          _buildEnhancedPerformanceChart(
                            state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.employeePerformance ?? [],
                          ),
                          const SizedBox(height: 24),

                          /// ---------- Customer Stats ----------
                          _buildSectionTitle("Customer Statistics"),
                          _buildEnhancedCustomerStats(
                            state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.customerStats!,
                          ),
                          const SizedBox(height: 24),

                          /// ---------- Top Customers ----------
                          _buildSectionTitle("Top Customers"),
                          _buildEnhancedTopCustomersTable(
                            state.projectGetAllAnalyticsState!.getAllAnalyticsResponse!.topCustomers ?? [],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  )
                      : Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          LoadingWidget.loadingWidget(context),
                          const SizedBox(height: 16),
                          Text(
                            "Loading Analytics...",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )

                ],
              ),
            )),
            bottomNavigationBar: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.grey2,
                border: Border(
                  top: BorderSide(
                    color: Colors.grey.withOpacity(0.2),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Select Month",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textHeading,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      showCustomMonthPicker(
                        context: context,
                        initialMonth: state.selectedMonth!,
                        initialYear: state.selectedYear!,
                        onSubmit: (month, year) async {
                          final startDate = DateTime(year, month, 1);
                          final endDate = DateTime(year, month + 1, 0);

                          getCubit(context).emitState(
                            state.copyWith(
                              selectedMonth: month,
                              selectedYear: year,
                              startDate: startDate,
                              endDate: endDate,
                            ),
                          );

                          await fetchRecords(context, startDate, endDate);
                        },
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.3),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(
                            Icons.calendar_month,
                            size: 20,
                            color: AppColors.bgPrimary,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "${AppDateTimeUtils.getMonthName(state.selectedMonth!)} ${state.selectedYear}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textHeading,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.arrow_drop_down,
                            size: 20,
                            color: Colors.grey[600],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _buildEnhancedQuickAccessButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Widget screen,
    required Color iconColor,
    required Color backgroundColor,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
                },
                icon: Icon(
                  icon,
                  color: iconColor,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Fonts.fontSize12,
                fontWeight: Fonts.f700,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }


  void showCustomMonthPicker({
    required BuildContext context,
    required int initialMonth,
    required int initialYear,
    required Function(int month, int year) onSubmit,
  }) {
    int selectedMonth = initialMonth;
    int selectedYear = initialYear;

    showDialog(
      context: context,
      builder: (context) {
        final width = MediaQuery.of(context).size.width;
        final childAspectRatio = width > 700 ? 4.4 : 2.2;

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              insetPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              backgroundColor: Colors.white,
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              /// 🔹 HEADER (Year selector)
              titlePadding: EdgeInsets.fromLTRB(20, 20, 20, 8),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    splashRadius: 22,
                    style: IconButton.styleFrom(
                      side: BorderSide(color: AppColors.bgPrimary, width: 1)
                    ),
                    icon: Icon(Icons.chevron_left, size: 28),
                    onPressed: () {
                      setState(() => selectedYear--);
                    },
                  ),
                  Container(
                    padding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.bgPrimary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "$selectedYear",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        color: AppColors.bgPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    splashRadius: 22,
                    style: IconButton.styleFrom(
                        side: BorderSide(color: AppColors.bgPrimary, width: 1)
                    ),
                    icon: Icon(Icons.chevron_right, size: 28),
                    onPressed: () {
                      setState(() => selectedYear++);
                    },
                  ),
                ],
              ),

              /// 🔹 MONTH GRID
              contentPadding:
              EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              content: SizedBox(
                width: double.maxFinite,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  itemCount: 12,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: childAspectRatio,
                  ),
                  itemBuilder: (context, index) {
                    final month = index + 1;
                    final isSelected = month == selectedMonth;

                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        setState(() => selectedMonth = month);
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.bgPrimary
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.bgPrimary
                                : Colors.grey.shade300,
                          ),
                          boxShadow: isSelected
                              ? [
                            BoxShadow(
                              color: AppColors.bgPrimary
                                  .withOpacity(0.25),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            )
                          ]
                              : [],
                        ),
                        child: Text(
                          AppDateTimeUtils.getMonthName(month),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color:
                            isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// 🔹 ACTION BUTTONS
              actionsPadding:
              EdgeInsets.fromLTRB(16, 8, 16, 16),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text("Cancel"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bgPrimary,
                    foregroundColor: Colors.white,
                    padding:
                    EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context); // close first
                    onSubmit(selectedMonth, selectedYear); // callback
                  },
                  child: Text(
                    "Submit",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }



  Widget _buildEnhancedKpiCard(String title, String value, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[800],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      margin: edge_insets_t_16,
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildEnhancedRevenueTrendChart(List<RevenueTrend> trends) {
    final spots = trends.map((e) {
      final date = DateTime.tryParse(e.date ?? "") ?? DateTime.now();
      return FlSpot(date.day.toDouble(), (e.total ?? 0).toDouble());
    }).toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              gridData: FlGridData(show: true, drawVerticalLine: true),
              borderData: FlBorderData(
                show: true,
                border: Border.all(color: Colors.grey[300]!),
              ),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  isCurved: true,
                  color: Colors.blue,
                  barWidth: 3,
                  isStrokeCapRound: true,
                  dotData: FlDotData(show: true),
                  belowBarData: BarAreaData(show: false),
                  spots: spots,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEnhancedPieChart(List<PaymentBreakdown> data) {
    final sections = data.map((e) {
      final total = (e.total ?? 0).toDouble();
      final colors = [Colors.blue, Colors.green, Colors.orange, Colors.purple, Colors.red];
      final color = colors[data.indexOf(e) % colors.length];

      return PieChartSectionData(
        value: total,
        title: '${e.type}\n₹${total.toInt()}',
        radius: 60,
        color: color,
        titleStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),
      );
    }).toList();

    final totalAmount = sections.fold(0.0, (sum, section) => sum + section.value).toInt();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 200,
          child: Row(
            children: [
              // Pie Chart
              Expanded(
                flex: 1,
                // width: 140,
                child: Stack(
                  children: [
                    PieChart(
                      PieChartData(
                        sections: sections,
                        centerSpaceRadius: 30,
                      ),
                    ),
                    Positioned.fill(
                      child: Center(
                        child: Text(
                          "Total\n₹$totalAmount",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textHeading,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Legends
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: data.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      final total = (item.total ?? 0).toDouble();
                      final colors = [Colors.blue, Colors.green, Colors.orange, Colors.purple, Colors.red];
                      final color = colors[index % colors.length];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '${item.type} - ',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textHeading,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '₹${total.toInt()}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textHeading,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEnhancedBarChart(List<TopServices> data) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              gridData: FlGridData(show: true),
              borderData: FlBorderData(
                show: true,
                border: Border.all(color: Colors.grey[300]!),
              ),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < data.length) {
                        final service = data[index];
                        return Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            service.name?.substring(0, Math.min(8, service.name?.length ?? 0)) ?? '',
                            style: const TextStyle(fontSize: 10),
                          ),
                        );
                      }
                      return const Text('');
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: true),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              barGroups: data.asMap().entries.map((entry) {
                final index = entry.key;
                final e = entry.value;
                final colors = [Colors.blue, Colors.green, Colors.orange, Colors.purple];
                final color = colors[index % colors.length];

                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: (e.bookings ?? 0).toDouble(),
                      color: color,
                      width: 16,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEnhancedPerformanceChart(List<EmployeePerformance> data) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: data.map((e) {
          return Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Colors.blue, size: 20),
              ),
              title: Text(
                e.name ?? "-",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text("Bookings: ${e.bookings}  |  Revenue: ₹${e.revenue}"),
              trailing: Chip(
                label: Text(
                  "₹${e.revenue}",
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                backgroundColor: Colors.green.withOpacity(0.1),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEnhancedCustomerStats(CustomerStats stats) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            "New Customers",
            stats.newCustomers?.toString() ?? "0",
            Icons.person_add,
            Colors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            "Returning",
            stats.returningCustomers?.toString() ?? "0",
            Icons.repeat,
            Colors.blue,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedTopCustomersTable(List<TopCustomers> customers) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Row
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Expanded(
                  flex: 3,
                  child: Text(
                    "Name",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    "Contact",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Total Spent",
                    style: TextStyle(fontWeight: FontWeight.w600),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          // Data Rows
          ...customers.map((c) {
            return Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Name
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person, size: 16, color: Colors.blue),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            c.name ?? '-',
                            style: const TextStyle(fontWeight: FontWeight.w500),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Contact
                  Expanded(
                    flex: 3,
                    child: Text(
                      c.contact ?? '-',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  // Total Spent
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Chip(
                        label: Text(
                          "₹${c.totalSpent ?? 0}",
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                        backgroundColor: Colors.green.withOpacity(0.1),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  @override
  ProjectAnalyticsByMonthScreenCubit createCubitAndAssignToController(
      BuildContext context) {
    ProjectAnalyticsByMonthScreenCubit cubit = ProjectAnalyticsByMonthScreenCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}
