import 'package:e_commerc_marckt/core/class/statusrequest.dart';
import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:e_commerc_marckt/core/function/handlingdata_controle.dart';
import 'package:e_commerc_marckt/data/datasource/remote/forgetpassword/verfiycode_forget_remote.dart';
import 'package:get/get.dart';

abstract class VerfiyCodeController extends GetxController {
  checkCode();
  goToResetPasword(String verificationCode);
}

class VerfiyCodeControllerImp extends VerfiyCodeController {
  String? email;
  StatusRequest statusRequest = StatusRequest.none;
  VerfiyCodeForgetData verfiycodeForgetData = VerfiyCodeForgetData(Get.find());
  @override
  goToResetPasword(verificationCode) async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await verfiycodeForgetData.postData(email!, verificationCode);
    statusRequest = handlingData(response);
    print("======================================$response nani");
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.toNamed(AppRoutesName.resetPassword, arguments: {"email": email});
      } else {
        Get.defaultDialog(title: "Woring", middleText: "verfiyCode Not Corect");
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    email = Get.arguments['email'];
    super.onInit();
  }

  @override
  checkCode() {}
}
