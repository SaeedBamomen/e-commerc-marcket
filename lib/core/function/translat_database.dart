import 'package:e_commerc_marckt/core/services/services.dart';
import 'package:get/get.dart';

translateDataBase(columnAr, columnEn) {
  MySrvices myServices = Get.find();
  if (myServices.sharedPreference.getString("lang") == "ar") {
    return columnAr;
  } else {
    return columnEn;
  }
}
