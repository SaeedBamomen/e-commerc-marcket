import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class LogInData {
  Crud crud;
  LogInData(this.crud);
  postData(String email, String password) async {
    var responst = await crud.postData(AppLink.logIn, {
      "email": email,
      "password": password,
    });
    return responst.fold((l) => l, (r) => r);
  }
}
