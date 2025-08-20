import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class VerfiyCodeSignUpData {
  Crud crud;
  VerfiyCodeSignUpData(this.crud);
  postData(String email, String verfiycode) async {
    var responst = await crud.postData(AppLink.verfiyCode, {
      "email": email,
      "verfiycode": verfiycode,
    });
    return responst.fold((l) => l, (r) => r);
  }
}
