import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../../app/app.locator.dart';
import '../../../../services/sharedpref_service.dart';
import '../../../common/apihelper/apihelper.dart';
import '../../../common/customwidget/snakbar_helper.dart';

class BookingModel extends BaseViewModel {
  final navigationService = locator<NavigationService>();
  final sharedpref = locator<SharedprefService>();

  String price = '';

  Future<void> book(BuildContext context, String number, String sverid) async {
    displayprogress(context);
    bool result = await ApiHelper.registerbooking(
        sharedpref.readString('number'),
        number,
        sverid,
        price,
        DateTime.now().toString(),
        context);
    hideprogress(context);
    if (result) {
      show_snackbar(context, "Booking sucessfully");
      navigationService.back();
    }
  }
}
