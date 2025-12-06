import 'dart:convert';

import 'package:basic/app/core/logger/log.dart';
import 'package:basic/app/project/models/user_account.dart';
import 'package:basic/app/project/request_response/create_user/create_user_request.dart';
import 'package:basic/app/project/request_response/create_user/create_user_response.dart';
import 'package:basic/app/project/request_response/delete_user/delete_user_request.dart';
import 'package:basic/app/project/request_response/delete_user/delete_user_response.dart';
import 'package:basic/app/project/request_response/get_all_users/get_all_users_request.dart';
import 'package:basic/app/project/request_response/get_all_users/get_all_users_response.dart';
import 'package:basic/app/project/request_response/update_user/update_user_request.dart';
import 'package:basic/app/project/request_response/update_user/update_user_response.dart';
import 'package:basic/app/project/request_response/user_login/user_login_request.dart';
import 'package:basic/app/project/request_response/user_login/user_login_response.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../repos/users_repo.dart';


@singleton
class UsersService {
  late UsersRepo usersRepo;

  UsersService(){
    usersRepo = GetIt.instance<UsersRepo>();
  }

  Future<UserLoginResponse> login(UserLoginRequest userLoginRequest) {
    return usersRepo.login(userLoginRequest);
  }

  Future<bool> saveUserAuthTokenToSharedPreference(
      UserAccount userAccount) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    logger.d(userAccount.toJson());
    return sharedPreferences.setString(
        "user", jsonEncode(userAccount.toJson()));
  }

  Future<bool> saveUserDetailsToSharedPreferenceUser(
      UserAccount userAccount) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    logger.d(userAccount.toJson());
    return sharedPreferences.setString(
        "user", jsonEncode(userAccount.toJson()));
  }

  Future<bool> deleteUserAuthTokenFromSharedPreferences() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.remove("user");
  }




  Future<GetAllUsersResponse> getAllUsers(GetAllUsersRequest request) {
    return usersRepo.getAllUsers(request);
  }

  Future<CreateUserResponse> createUser(CreateUserRequest request) {
    return usersRepo.createUser(request);
  }

  Future<UpdateUserResponse> updateUser(UpdateUserRequest request) {
    return usersRepo.updateUser(request);
  }

  Future<DeleteUserResponse> deleteUser(DeleteUserRequest request) {
    return usersRepo.deleteUser(request);
  }


}
