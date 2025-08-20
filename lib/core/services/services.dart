import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MySrvices extends GetxService {
  late SharedPreferences sharedPreference;
  Future<MySrvices> init() async {
    sharedPreference = await SharedPreferences.getInstance();
    return this;
  }
}

initialSrvices() async {
  await Get.putAsync(() => MySrvices().init());
}
