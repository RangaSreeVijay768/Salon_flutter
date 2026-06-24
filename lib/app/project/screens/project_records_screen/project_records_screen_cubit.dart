import 'package:basic/app/project/models/records_models.dart';
import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_previous_pending_records/project_get_all_previous_pending_records_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_products/project_get_all_products_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_records/project_get_all_records_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_users/project_get_all_users_cubit.dart';
import 'package:basic/app/project/widgets/project_get_filtered_records/project_get_filtered_records_cubit.dart';
import 'package:basic/app/project/widgets/project_get_records_by_date/project_get_records_by_date_cubit.dart';
import 'package:basic/app/project/widgets/project_records_filters_sidesheet/project_records_filters_sidesheet_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_records_screen_state.dart';

part 'project_records_screen_cubit.freezed.dart';

class ProjectRecordsScreenCubit extends BaseCubit<ProjectRecordsScreenState> {
  ProjectRecordsScreenCubit({required super.context})
      : super(initialState: ProjectRecordsScreenState.initial()){
    loadFilterPreferences();
  }


  Future<Map<String, dynamic>> loadFilterPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    final customerId = prefs.getString('filter_customerId');
    final serviceId = prefs.getString('filter_serviceId');
    final employeeId = prefs.getString('filter_employeeId');
    final paymentType = prefs.getString('filter_paymentType');
    final startDateStr = prefs.getString('filter_startDate');
    final endDateStr = prefs.getString('filter_endDate');


    emit(state.copyWith(
        startDate: startDateStr,
        endDate: endDateStr,
        customerId: customerId,
        employeeId: employeeId,
        serviceId: serviceId,
        paymentType: paymentType
    ));

    return {};
  }


  Future<void> clearFilters() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('filter_customerId');
    await prefs.remove('filter_serviceId');
    await prefs.remove('filter_employeeId');
    await prefs.remove('filter_paymentType');
    await prefs.remove('filter_startDate');
    await prefs.remove('filter_endDate');
    await prefs.remove('filter_userId');
  }


  Future<void> launchCall(String phone) async {
    final Uri url = Uri(scheme: "tel", path: phone);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }



  String buildWhatsappMessage(Records record) {
    final customerName = record.customer?.name ?? "Customer";
    final salonName = "RV Salon";
    final dateStr = record.date != null
        ? DateFormat('dd MMM yyyy').format(record.date!)
        : DateFormat('dd MMM yyyy').format(DateTime.now());

    // SERVICE LIST
    final serviceText = record.service != null && record.service!.isNotEmpty
        ? record.service!.map((s) => "✓ ${s.name}").join("\n")
        : "No services";

    // PRODUCT LIST WITH TOTAL PER PRODUCT
    final productText = record.product != null && record.product!.isNotEmpty
        ? record.product!.map((p) {
      final qty = p.quantity ?? 1;
      final price = p.price ?? 0;
      final total = qty * price;
      return "✓ ${p.name} (Qty: $qty) - ₹${total.toStringAsFixed(2)}";
    }).join("\n")
        : "No products";

    // CALCULATIONS
    final serviceAmount = record.amount ?? 0;
    final productTotal = record.product != null && record.product!.isNotEmpty
        ? record.product!
        .map((p) => (p.quantity ?? 1) * (p.price ?? 0))
        .fold(0.0, (a, b) => a + b)
        : 0;
    final grandTotal = serviceAmount + productTotal;

    final paymentType = record.paymentType?.toUpperCase() ?? "N/A";

    final message = """
*✨ RV SALON ✨*

*INVOICE RECEIPT*
━━━━━━━━━━━━━━━━━━━━
Date: $dateStr
Customer: ${customerName.toUpperCase()}

*SERVICES*
━━━━━━━━━━━━━━━━━━━━
$serviceText

*PRODUCTS*
━━━━━━━━━━━━━━━━━━━━
$productText

*BILL SUMMARY*
━━━━━━━━━━━━━━━━━━━━
Services: ₹${serviceAmount.toStringAsFixed(2)}
Products: ₹${productTotal.toStringAsFixed(2)}
━━━━━━━━━━━━━━━━━━━━
*GRAND TOTAL: ₹${grandTotal.toStringAsFixed(2)}*
━━━━━━━━━━━━━━━━━━━━

Payment: $paymentType

Thank you for choosing RV Salon!
We hope to see you again soon.

_Note: Please keep this receipt for future reference._
""";

    return message;
  }



  Future<void> launchWhatsapp(String phone, String message) async {
    final String number = phone.replaceAll(" ", "");
    final String encodedMessage = Uri.encodeComponent(message);

    final Uri whatsappUri = Uri.parse(
        "whatsapp://send?phone=$number&text=$encodedMessage");

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(
        whatsappUri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      // fallback (WhatsApp not installed)
      final Uri fallbackUri = Uri.parse(
          "https://wa.me/$number?text=$encodedMessage");
      await launchUrl(fallbackUri, mode: LaunchMode.externalApplication);
    }
  }


// Future<void> launchWhatsapp(String phone) async {
  //   final String number = phone.replaceAll(" ", "");
  //
  //   final Uri whatsappUri = Uri.parse("whatsapp://send?phone=$number");
  //
  //   if (await canLaunchUrl(whatsappUri)) {
  //     await launchUrl(
  //       whatsappUri,
  //       mode: LaunchMode.externalApplication,
  //     );
  //   } else {
  //     // fallback for web / devices without WhatsApp
  //     final Uri fallbackUri = Uri.parse("https://wa.me/$number");
  //     await launchUrl(fallbackUri, mode: LaunchMode.externalApplication);
  //   }
  // }

}
