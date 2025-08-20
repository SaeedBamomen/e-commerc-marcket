import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class VerfiyCodeForgetData {
  Crud crud;
  VerfiyCodeForgetData(this.crud);
  postData(String email, String verfiycode) async {
    var responst = await crud.postData(AppLink.verfiyCodeForget, {
      "email": email,
      "verfiycode": verfiycode,
    });
    return responst.fold((l) => l, (r) => r);
  }
}
