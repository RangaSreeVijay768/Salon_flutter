import 'dart:convert';

import 'package:basic/app/core/api_url/api_url.dart';
import 'package:basic/app/core/logger/log.dart';
import 'package:basic/app/project/request_response/user_login/user_login_request.dart';
import 'package:basic/app/project/request_response/user_login/user_login_response.dart';
import 'package:basic/app/project/services/users_service.dart';
import 'package:basic/app/themes/toast.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'onboarding_login_widget_state.dart';

part 'onboarding_login_widget_cubit.freezed.dart';

class OnboardingLoginWidgetCubit extends BaseCubit<OnboardingLoginWidgetState> {
  late UsersService usersService;
  final ValueNotifier<bool> loadingButtonNotifier = ValueNotifier<bool>(false);

  OnboardingLoginWidgetCubit({required super.context})
      : super(initialState: OnboardingLoginWidgetState.initial()) {
    usersService = GetIt.instance<UsersService>();
  }

  setLoadingButtonStatus(bool? val) {
    loadingButtonNotifier.value = val!;
  }

  setEmail(String? val) {
    emit(state.copyWith(email: val));
  }

  setPassword(String? val) {
    emit(state.copyWith(password: val));
  }


  UserLoginRequest createRequestData({String? email, String? password}) {
    final request = UserLoginRequest(
        email: email ?? state.email,
        password: password ?? state.password
    );
    return request;
  }

  Future<UserLoginResponse> adminLogin(UserLoginRequest request) async {
    return usersService.login(request).then((value) {
      if (value.user != null) {
        emit(state.copyWith(
            userLoginResponse: value, userLoginStatus: BooleanStatus.success));
        logger.d(value.toJson());
        usersService.saveUserAuthTokenToSharedPreference(value);
      } else {
        emit(state.copyWith(userLoginStatus: BooleanStatus.error));
        ShowToast.toast("Invalid credentials", Colors.redAccent);
      }
      return Future.value(value);
    }).catchError((error) {
      emit(state.copyWith(userLoginStatus: BooleanStatus.error));
      showErrorMessage("Invalid credentials");
      throw error;
    });
  }


  // Future<void> updateUserDetailsInSharedPreferences(UserDetails userDetails, UserManager userManager) async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //
  //   // Load existing user JSON string
  //   final userJsonString = sharedPreferences.getString("user");
  //   if (userJsonString == null) return;
  //
  //   // Decode to a Map
  //   final Map<String, dynamic> userMap = jsonDecode(userJsonString);
  //
  //   // Get nested result object and update values
  //   final result = userMap["result"];
  //   if (result is Map<String, dynamic>) {
  //     result["id"] = userDetails.id;
  //     result["email"] = userDetails.email;
  //     result["job_title"] = userDetails.jobTitle;
  //     result["employee_id"] = userDetails.employeeId;
  //     result["parent_id"] = userManager.parentId;
  //   }
  //
  //   // Save back to shared preferences
  //   await sharedPreferences.setString("user", jsonEncode(userMap)).then((_) => {
  //     ShowToast.toast("LoggedIn Successfully", Colors.greenAccent),
  //     context.go("/home")
  // });
  // }


}
