import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../themes/app_colors.dart';

class AppScaffoldBasic extends StatelessWidget {
  final Widget? body;
  final String? title;
  final Widget? appBarTitle;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;



  AppScaffoldBasic({this.body, this.title, this.appBarTitle, this.bottomNavigationBar, this.floatingActionButton});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: appBarTitle,
        centerTitle: true,
        actions: [
          // PopupMenuButtonWidget(),
          SizedBox(width: 10,)
        ],
      ),
      // drawer: OnboardingDrawerWidget(),
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
