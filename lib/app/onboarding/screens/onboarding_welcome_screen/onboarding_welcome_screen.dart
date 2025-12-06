import 'package:basic/app/onboarding/widgets/onboarding_login_widget/onboarding_login_widget.dart';
import 'package:basic/app/themes/app_colors.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'onboarding_welcome_screen_controller.dart';
import 'onboarding_welcome_screen_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class OnboardingWelcomeScreen
    extends BaseStatelessWidget<OnboardingWelcomeScreenController,
        OnboardingWelcomeScreenCubit,
        OnboardingWelcomeScreenState> {
  OnboardingWelcomeScreen({Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OnboardingWelcomeScreenCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<
          OnboardingWelcomeScreenCubit,
          OnboardingWelcomeScreenState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Scaffold(
            backgroundColor: AppColors.white,
            body: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.white,
                    AppColors.white,
                    AppColors.bgPrimary.withOpacity(0.05),
                  ],
                ),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: edge_insets_16,
                  child: Container(
                    margin: edge_insets_t_40,
                    alignment: Alignment.center,
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: borderRadius.br_20,
                      ),
                      shadowColor: AppColors.bgPrimary.withOpacity(0.2),
                      child: Container(
                        padding: edge_insets_24,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: borderRadius.br_20,
                          border: Border.all(
                            color: AppColors.grey2.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: OnboardingLoginWidget(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  OnboardingWelcomeScreenCubit createCubitAndAssignToController(
      BuildContext context) {
    OnboardingWelcomeScreenCubit cubit = OnboardingWelcomeScreenCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}