import 'package:constructify/ui/views/auth/login/login_view.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../../app/app.locator.dart';
import '../../../../app/app.router.dart';
import '../../../../services/sharedpref_service.dart';

class AdminViewModel extends BaseViewModel {
  final _sharedpref = locator<SharedprefService>();
  final _navigationService = locator<NavigationService>();

  void logout() {
    _sharedpref.remove('email');
    _sharedpref.remove('cat');
    _navigationService.clearStackAndShow(Routes.loginView);
    _navigationService.replaceWithTransition(const LoginView(),
        routeName: Routes.loginView,
        transitionStyle: Transition.rightToLeft);
  }
}
