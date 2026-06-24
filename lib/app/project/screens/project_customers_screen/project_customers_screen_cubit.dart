import 'package:basic/app/project/widgets/project_get_all_customers/project_get_all_customers_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_customers_screen_state.dart';

part 'project_customers_screen_cubit.freezed.dart';

class ProjectCustomersScreenCubit
    extends BaseCubit<ProjectCustomersScreenState> {
  ProjectCustomersScreenCubit({required super.context})
      : super(initialState: ProjectCustomersScreenState.initial());


  void openWhatsApp(String phone, String message) async {
    final cleanedPhone = phone.startsWith('91') ? phone : '91$phone';

    final uri = Uri.parse(
      'whatsapp://send?phone=$cleanedPhone&text=${Uri.encodeComponent(message)}',
    );

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }}
