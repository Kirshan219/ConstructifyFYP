import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../../app/app.locator.dart';
import '../../../../services/sharedpref_service.dart';

class UserViewModel extends BaseViewModel {
  final sharedpref = locator<SharedprefService>();
  final navigationService = locator<NavigationService>();

  TextEditingController search = TextEditingController();

  Future<void> book(
      BuildContext context, String number, String sverid, int price) async {

  }
}
