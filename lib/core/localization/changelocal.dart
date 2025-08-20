import 'package:e_commerc_marckt/core/constant/apptheme.dart';
import 'package:e_commerc_marckt/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocaleController extends GetxController {
  Locale? language;
  MySrvices mySrvice = Get.find();
  ThemeData appTheme = themeEnglish;

  changeLanguage(String langacode) {
    Locale locale = Locale(langacode);
    mySrvice.sharedPreference.setString("lang", langacode);
    appTheme = langacode == "ar" ? themeArabic : themeEnglish;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedPrefLang = mySrvice.sharedPreference.getString("lang");
    if (sharedPrefLang == "ar") {
      language = const Locale("ar");
      appTheme = themeArabic;
    } else if (sharedPrefLang == "en") {
      language = const Locale("en");
      appTheme = themeEnglish;
    } else {
      language = Locale(Get.deviceLocale!.languageCode);
      appTheme = themeEnglish;
    }
    super.onInit();
  }
}
