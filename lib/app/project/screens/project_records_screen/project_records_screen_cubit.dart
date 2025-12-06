import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_employees/project_get_all_employees_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_records/project_get_all_records_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_services/project_get_all_services_cubit.dart';
import 'package:basic/app/project/widgets/project_get_all_users/project_get_all_users_cubit.dart';
import 'package:basic/app/project/widgets/project_get_filtered_records/project_get_filtered_records_cubit.dart';
import 'package:basic/app/project/widgets/project_get_records_by_date/project_get_records_by_date_cubit.dart';
import 'package:basic/app/project/widgets/project_records_filters_sidesheet/project_records_filters_sidesheet_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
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

}
