import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);
  getData(String id) async {
    var responst =
        await crud.postData(AppLink.itemsView, {"id": id.toString()});
    return responst.fold((l) => l, (r) => r);
  }
}
