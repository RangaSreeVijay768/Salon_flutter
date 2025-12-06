import 'package:basic/app/core/logger/log.dart';
import 'package:basic/app/project/request_response/user_login/user_login_response.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../../authentication/authentication_cubit.dart';
import '../../../core/utils/authentication/authentication_utils.dart';
import '../../../themes/app_colors.dart';
import '../../../themes/fonts.dart';
import '../../../themes/input_styles.dart';
import '/app/themes/borders.dart';
import '/app/themes/edge_insets.dart';
import 'package:go_router/go_router.dart';

import 'onboarding_login_widget_controller.dart';
import 'onboarding_login_widget_cubit.dart';

import '/app/core/widgets/base_stateless_widget.dart';

class OnboardingLoginWidget
    extends BaseStatelessWidget<OnboardingLoginWidgetController,
        OnboardingLoginWidgetCubit,
        OnboardingLoginWidgetState> {
  OnboardingLoginWidget({Key? key, super.controller, super.onStateChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OnboardingLoginWidgetCubit>(
      create: (context) => createCubitAndAssignToController(context),
      child: BlocConsumer<OnboardingLoginWidgetCubit,
          OnboardingLoginWidgetState>(
        listener: (context, state) {
          if (onStateChanged != null) {
            onStateChanged!(state);
          }
        },
        builder: (context, state) {
          initializeController(context);
          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                Container(
                  // margin: edge_insets_t_24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sign in",
                        style: TextStyle(
                          fontSize: Fonts.fontSize40,
                          fontWeight: Fonts.f700,
                          color: AppColors.bgPrimary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Container(
                        height: 4,
                        width: 60,
                        margin: edge_insets_t_8,
                        decoration: BoxDecoration(
                          color: AppColors.bgPrimary.withOpacity(0.3),
                          borderRadius: borderRadius.br_5,
                        ),
                      ),
                    ],
                  ),
                ),

                // Subtitle
                Container(
                  margin: edge_insets_t_12,
                  child: Text(
                    "Welcome aboard! Your work just got smarter.",
                    style: TextStyle(
                      fontWeight: Fonts.f400,
                      fontSize: Fonts.fontSize16,
                      color: AppColors.grey1,
                      height: 1.5,
                    ),
                  ),
                ),

                // Form Section
                Container(
                  margin: edge_insets_t_36,
                  child: Column(
                    children: [
                      // Email Field
                      Container(
                        margin: edge_insets_b_20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: edge_insets_b_8,
                              child: Text(
                                "Email",
                                style: TextStyle(
                                  fontWeight: Fonts.f500,
                                  fontSize: Fonts.fontSize14,
                                  color: AppColors.bgPrimary,
                                ),
                              ),
                            ),
                            TextField(
                              decoration: InputStyles.formTemplateInput(
                                hintText: "Enter your Email",
                              ).copyWith(
                                contentPadding: edge_insets_16,
                                prefixIcon: Padding(
                                  padding: edge_insets_x_12,
                                  child: Icon(Icons.email_outlined,
                                    color: AppColors.grey1.withOpacity(0.7),
                                    size: 20,
                                  ),
                                ),
                              ),
                              onChanged: (email) {
                                getCubit(context).setEmail(email);
                              },
                            ),
                          ],
                        ),
                      ),

                      // Password Field
                      Container(
                        margin: edge_insets_b_20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: edge_insets_b_8,
                              child: Text(
                                "Password",
                                style: TextStyle(
                                  fontWeight: Fonts.f500,
                                  fontSize: Fonts.fontSize14,
                                  color: AppColors.bgPrimary,
                                ),
                              ),
                            ),
                            TextField(
                              obscureText: true,
                              decoration: InputStyles.formTemplateInput(
                                hintText: "Enter your Password",
                              ).copyWith(
                                contentPadding: edge_insets_16,
                                prefixIcon: Padding(
                                  padding: edge_insets_x_12,
                                  child: Icon(Icons.lock_outline,
                                    color: AppColors.grey1.withOpacity(0.7),
                                    size: 20,
                                  ),
                                ),
                                // suffixIcon: Padding(
                                //   padding: edge_insets_x_12,
                                //   child: Icon(Icons.visibility_outlined,
                                //     color: AppColors.grey1.withOpacity(0.5),
                                //     size: 20,
                                //   ),
                                // ),
                              ),
                              onChanged: (password) {
                                getCubit(context).setPassword(password);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Login Button
                Container(
                  margin: edge_insets_t_44,
                  child: ValueListenableBuilder(
                    valueListenable: getCubit(context).loadingButtonNotifier,
                    builder: (context, isLoading, _) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: borderRadius.br_12,
                          boxShadow: [
                            if (!isLoading &&
                                state.email != null &&
                                state.email!.trim().isNotEmpty &&
                                state.password != null &&
                                state.password!.trim().isNotEmpty)
                              BoxShadow(
                                color: AppColors.bgPrimary.withOpacity(0.3),
                                blurRadius: 15,
                                offset: Offset(0, 4),
                              ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  padding: edge_insets_y_16,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: borderRadius.br_12,
                                  ),
                                  disabledBackgroundColor: AppColors.grey2.withOpacity(0.6),
                                  backgroundColor: AppColors.bgPrimary,
                                  shadowColor: Colors.transparent,
                                ),
                                onPressed: (state.email == null ||
                                    state.email!.trim().isEmpty ||
                                    state.password == null ||
                                    state.password!.trim().isEmpty || isLoading)
                                    ? null
                                    : () async {
                                  try {
                                    getCubit(context).setLoadingButtonStatus(true);
                                    UserLoginResponse userAccount = await getCubit(context).adminLogin(
                                      getCubit(context).createRequestData(),
                                    );
                                    logger.d(userAccount.user?.toJson());
                                    await BlocProvider.of<AuthenticationCubit>(context)
                                        .saveUserAccount(userAccount);
                                    await AuthenticationUtils.getUserAccountFromSharedPreferences();
                                    if(userAccount.user != null) {
                                      context.go('/home');
                                    }
                                  } finally {
                                    getCubit(context).setLoadingButtonStatus(false);
                                  }
                                },
                                child: isLoading
                                    ? SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                                    : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Sign In",
                                      style: TextStyle(
                                          fontSize: Fonts.fontSize16,
                                          fontWeight: Fonts.f600,
                                          color: AppColors.white,
                                          letterSpacing: 0.5
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(Icons.arrow_forward_rounded,
                                      color: AppColors.white,
                                      size: 18,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),

              ],
            ),
          );
        },
      ),
    );
  }

  @override
  OnboardingLoginWidgetCubit createCubitAndAssignToController(
      BuildContext context) {
    OnboardingLoginWidgetCubit cubit = OnboardingLoginWidgetCubit(
        context: context);
    controller?.cubit = cubit;
    controller?.childContext = context;
    return cubit;
  }
}