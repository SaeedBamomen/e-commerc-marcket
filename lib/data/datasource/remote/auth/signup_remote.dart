import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class SignUpData {
  Crud crud;
  SignUpData(this.crud);
  postData(String username, String password, String email, String phone) async {
    var responst = await crud.postData(AppLink.signUpLink, {
      "username": username,
      "password": password,
      "email": email,
      "phone": phone,
    });
    return responst.fold((l) => l, (r) => r);
  }
}
