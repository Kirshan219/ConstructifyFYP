import 'package:constructify/ui/views/chatcommon/chating/chating_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../../app/app.locator.dart';
import '../../../../app/app.router.dart';
import '../../../../services/sharedpref_service.dart';
import '../../../common/apihelper/apihelper.dart';

class UserViewModel extends BaseViewModel {
  final sharedpref = locator<SharedprefService>();
  final navigationService = locator<NavigationService>();

  TextEditingController search = TextEditingController();
  String type = 's';

  Future<void> chat(String email) async {
    Map c = await ApiHelper.registerchat(sharedpref.readString("email"), email);
    if (c['status']) {
      navigationService.navigateWithTransition(
          ChatingView(
            id: c['message'],
            did: c['did'],
          ),
          routeName: Routes.chatingView,
          transitionStyle: Transition.rightToLeft);
    }
  }
}
