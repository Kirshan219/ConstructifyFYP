import 'package:constructify/ui/views/auth/login/login_view.dart';
import 'package:constructify/ui/views/chatcommon/allchat/allchat_view.dart';
import 'package:constructify/ui/views/wishlist/wishlist_view.dart';
import 'package:constructify/ui/widgets/common/orders/orders.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../../app/app.locator.dart';
import '../../../../app/app.router.dart';
import '../../../../services/sharedpref_service.dart';

class UserdetailsModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final sharedpref = locator<SharedprefService>();

  void logout() {
    sharedpref.setString('auth', 'false');
    sharedpref.remove('name');
    sharedpref.remove('number');
    sharedpref.remove('cat');
    sharedpref.remove('img');
    sharedpref.remove('deviceid');
    _navigationService.clearStackAndShow(Routes.loginView);
    _navigationService.replaceWithTransition(const LoginView(),
        routeName: Routes.loginView, transitionStyle: Transition.rightToLeft);
  }

  void allchats() {
    _navigationService.navigateWithTransition(const AllchatView(),
        routeName: Routes.allchatView, transitionStyle: Transition.rightToLeft);
  }

  void wishlist() {
    _navigationService.navigateWithTransition(const WishlistView(),
        routeName: Routes.wishlistView, transitionStyle: Transition.rightToLeft);
  }

  void allorders() {
    _navigationService.navigateWithTransition(
        Orders(
          servant: false,
        ),
        routeName: Routes.allchatView,
        transitionStyle: Transition.rightToLeft);
  }
}
