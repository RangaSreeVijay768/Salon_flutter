
import 'dart:ui';

import 'package:flutter/cupertino.dart';

import 'app_colors.dart';

abstract class borderRadius {
  static const br_t_20 = BorderRadius.only(
      topLeft: Radius.circular(20), topRight: Radius.circular(20));
  static const br_t_10 = BorderRadius.only(
      topLeft: Radius.circular(10), topRight: Radius.circular(10));
  static const br_t_5 = BorderRadius.only(
      topLeft: Radius.circular(5), topRight: Radius.circular(5));

  static BorderRadius br_0 = BorderRadius.circular(0);
  static BorderRadius br_5 = BorderRadius.circular(5);
  static BorderRadius br_6 = BorderRadius.circular(6);
  static BorderRadius br_8 = BorderRadius.circular(8);
  static BorderRadius br_10 = BorderRadius.circular(10);
  static BorderRadius br_12 = BorderRadius.circular(12);
  static BorderRadius br_16 = BorderRadius.circular(16);
  static BorderRadius br_18 = BorderRadius.circular(18);
  static BorderRadius br_20 = BorderRadius.circular(20);
  static BorderRadius br_30 = BorderRadius.circular(30);
  static BorderRadius br_100 = BorderRadius.circular(100);
}

abstract class borders {
  static Border b_1px_grey4 = Border.all(color: AppColors.grey4, width: 1);
  static Border b_1px_grey2 = Border.all(color: AppColors.grey2, width: 1);
  static Border b_1px_green = Border.all(color: AppColors.green , width: 1);
  static Border b_1px_red = Border.all(color: AppColors.red , width: 1);
  static Border b_3px_green = Border.all(color: AppColors.green , width: 3);
  static Border b_5px_rainbow = Border.all(color: AppColors.rainbow7 , width: 2);
  static Border b_1px_bgPrimary = Border.all(color: AppColors.bgPrimary, width: 1);
  static Border b_1px_bgPrimary03 = Border.all(color: AppColors.bgPrimary03, width: 0.3);
  static Border b_1px_warning = Border.all(color: AppColors.warning, width: 1);
  static Border b_2px_bgPrimary = Border.all(color: AppColors.bgPrimary, width: 2);
  static Border b_1px_bgLightBlue = Border.all(color: AppColors.bgLightBlue, width: 1);
  static Border b_2px_bgLightBlue = Border.all(color: AppColors.bgLightBlue, width: 2);
  static Border b_2px_transparent = Border.all(color: AppColors.transparent, width: 2);

  static Border bt_1px_grey4 = const Border(
      top: BorderSide(
        color: AppColors.grey4,
        width: 1,
      ));
  static Border bt_1px_grey2 = const Border(
      top: BorderSide(
        color: AppColors.grey2,
        width: 1,
      ));
  static Border bt_2px_grey2 = const Border(
      top: BorderSide(
        color: AppColors.grey2,
        width: 2,
      ));
  static Border bt_1px_bgLightBlue = const Border(
      top: BorderSide(
        color: AppColors.bgLightBlue,
        width: 1,
      ));
  static Border bt_1px_bgPrimary = const Border(
      top: BorderSide(
        color: AppColors.bgPrimary,
        width: 1,
      ));
  static Border bt_2px_bgLightBlue = const Border(
      top: BorderSide(
        color: AppColors.bgLightBlue,
        width: 2,
      ));


  static Border bb_1px_bgPrimary = const Border(
      bottom: BorderSide(
        color: AppColors.bgPrimary,
        width: 1,
      ));

  static Border bb_2px_bgPrimary = const Border(
      bottom: BorderSide(
        color: AppColors.bgPrimary,
        width: 2,
      ));

  static Border bb_1px_grey1 = const Border(
      bottom: BorderSide(
        color: Color(0xFFEAEAEA),
        width: 1,
      ));
  static Border bb_1px_grey4 = const Border(
      bottom: BorderSide(
        color: AppColors.grey4,
        width: 1,
      ));
  static Border bbl_1px_normal = const Border(
      left: BorderSide(
          color: Color(0xff000000),
          width: 1
      ),
      bottom: BorderSide(
          color: Color(0xff000000),
          width: 1
      )
  );

}
