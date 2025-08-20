import 'package:e_commerc_marckt/binding/initialbinding.dart';
import 'package:e_commerc_marckt/core/localization/changelocal.dart';
import 'package:e_commerc_marckt/core/localization/transation.dart';
import 'package:e_commerc_marckt/core/services/services.dart';
import 'package:e_commerc_marckt/routes.dart';
import 'package:e_commerc_marckt/view/screen/homescreen.dart';
import 'package:e_commerc_marckt/view/screen/productdetails.dart';
import 'package:e_commerc_marckt/view/screen/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialSrvices();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());
    return GetMaterialApp(
      translations: MyTransation(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      locale: controller.language,
      theme: controller.appTheme,
      initialBinding: InitialBindings(),
      //home: Settings(),
      //routes: routes,
      getPages: routesGet,
    );
  }
}
