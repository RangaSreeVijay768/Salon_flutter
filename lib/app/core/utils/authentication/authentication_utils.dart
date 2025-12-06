import 'dart:convert';

import 'package:basic/app/project/models/user_account.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../logger/log.dart';


class AuthenticationUtils {
  static UserAccount? loggedUser;

  static Future<UserAccount?> getUserAccountFromSharedPreferences() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? userAccountString = sharedPreferences.getString("user");
    if (userAccountString != null && userAccountString.isNotEmpty) {
      UserAccount userAccount =
      UserAccount.fromJson(jsonDecode(userAccountString));
      logger.d(userAccount.user!.toJson());
      loggedUser = userAccount;
      return Future.value(userAccount);
    }
    return Future.value(null);
  }
}





