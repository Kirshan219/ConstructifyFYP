import 'package:constructify/ui/common/apihelper/firebsaeuploadhelper.dart';
import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../../app/app.locator.dart';
import '../../../../services/sharedpref_service.dart';
import '../../../common/apihelper/apihelper.dart';
import '../../../common/customwidget/snakbar_helper.dart';

class AddserviceModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final sharedpref = locator<SharedprefService>();

  TextEditingController price = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController des = TextEditingController();

  bool update = false;
  String type = "";
  void first(Map data, String typee) {
    type = typee;
    if (data.isEmpty) {
      update = false;
    } else {
      update = true;
      price.text = data['price'];
      title.text = data['title'];
      des.text = data['des'];
    }
  }

  Future<void> delete(Map data, BuildContext context) async {
    displayprogress(context);
    await ApiHelper.deleteservice(data['_id'], context);
    hideprogress(context);
    back();
  }

  Future<void> addservice(BuildContext context, Map data, String type) async {
    if (price.text.isEmpty || title.text.isEmpty || des.text.isEmpty) {
      show_snackbar(context, "allfields");
    } else {
      displayprogress(context);
      late bool check;
      if (update) {
        check = await ApiHelper.updatedgrapher(
            data['_id'], title.text, des.text, price.text, context);
      } else {
        check = await ApiHelper.registerservice(sharedpref.readString('number'),
            title.text, des.text, price.text, type, context);
      }
      FirebaseHelper.sendPushMessage(
          sharedpref.readString("deviceid"),
          type == "b"
              ? "BroadCast"
              : type == "p"
                  ? "Service"
                  : type == "a"
                      ? "Auction"
                      : "Product",
          title.text);
      if (check) {
        hideprogress(context);
        back();
      } else {
        hideprogress(context);
      }
    }
  }

  void back() {
    _navigationService.back();
  }
}
