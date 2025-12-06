import 'package:basic/app/core/utils/authentication/authentication_utils.dart';
import 'package:basic/app/onboarding/screens/onboarding_welcome_screen/onboarding_welcome_screen.dart';
import 'package:basic/app/onboarding/widgets/onboarding_login_widget/onboarding_login_widget.dart';
import 'package:basic/app/project/screens/project_dashboard_screen/project_dashboard_screen.dart';
import 'package:basic/app/project/screens/project_records_screen/project_records_screen.dart';
import 'package:basic/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart';

import '../authentication/authentication_cubit.dart';
import '../core/database/boolean_status.dart';




final GoRouter router = GoRouter(routes: [


  GoRoute(
      path: '/',
      builder: (context, state) {
        return BlocListener<AuthenticationCubit, AuthenticationState>(
          listener: (context, state) {
            if (state.authenticationStatus == BooleanStatus.success) {
              context.go('/home');
            } else if (state.authenticationStatus == BooleanStatus.error) {
              context.go('/welcome');
            } else {
              context.go('/welcome');
            }
          },
          child: const SizedBox(),
        );
      }),
  GoRoute(
      path: '/home',
      builder: (context, state) {
        return AuthenticationUtils.loggedUser!.user!.role == 0 ? ProjectRecordsScreen() : ProjectDashboardScreen();
      }),
  GoRoute(
      path: '/welcome',
      builder: (context, state) {
        return OnboardingWelcomeScreen();
      }),


]);

