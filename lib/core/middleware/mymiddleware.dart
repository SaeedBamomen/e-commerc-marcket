import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:e_commerc_marckt/core/services/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class MyMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;
  MySrvices myServices = Get.find();
  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharedPreference.getString("step") == "2") {
      return const RouteSettings(name: AppRoutesName.homePage);
    }
    if (myServices.sharedPreference.getString("step") == "1") {
      return const RouteSettings(name: AppRoutesName.login);
    }
    return null;
  }
}
