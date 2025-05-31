import 'package:constructify/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:constructify/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:constructify/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:constructify/services/fire_service.dart';
import 'package:constructify/services/sharedpref_service.dart';
import 'package:constructify/ui/views/sellers/seller/seller_view.dart';
import 'package:constructify/ui/views/users/user/user_view.dart';
import 'package:constructify/ui/views/admins/admin/admin_view.dart';
import 'package:constructify/ui/views/auth/login/login_view.dart';
import 'package:constructify/ui/views/chatcommon/allchat/allchat_view.dart';
import 'package:constructify/ui/views/chatcommon/chating/chating_view.dart';
import 'package:constructify/ui/views/shopkeeper/shopkeeper_view.dart';
import 'package:constructify/ui/views/auth/signup/signup_view.dart';
import 'package:constructify/ui/views/auth/signup/signup_view.dart';
import 'package:constructify/ui/views/wishlist/wishlist_view.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: StartupView),
    MaterialRoute(page: SellerView),
    MaterialRoute(page: UserView),
    MaterialRoute(page: AdminView),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: AllchatView),
    MaterialRoute(page: ChatingView),
    MaterialRoute(page: ShopkeeperView),
    MaterialRoute(page: SignupView),
    MaterialRoute(page: SignupView),
    MaterialRoute(page: WishlistView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: FireService),
    LazySingleton(classType: SharedprefService),
// @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
