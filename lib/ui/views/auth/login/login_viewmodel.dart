import 'package:constructify/ui/views/auth/signup/signup_view.dart';
import 'package:constructify/ui/views/sellers/seller/seller_view.dart';
import 'package:constructify/ui/views/shopkeeper/shopkeeper_view.dart';
import 'package:constructify/ui/views/users/user/user_view.dart';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../../app/app.locator.dart';
import '../../../../app/app.router.dart';
import '../../../../services/fire_service.dart';
import '../../../../services/sharedpref_service.dart';
import '../../../common/apihelper/apihelper.dart';
import '../../../common/customwidget/snakbar_helper.dart';
import '../../admins/admin/admin_view.dart';

class LoginViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final _firebase = locator<FireService>();
  final _sharedpref = locator<SharedprefService>();

  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();

  Future<void> login(BuildContext context) async {
    if (email.text.isEmpty || pass.text.isEmpty) {
      show_snackbar(context, "Fill all fields");
    } else if (!EmailValidator.validate(email.text)) {
      show_snackbar(context, "Enter correct email");
    } else if (email.text == "admin@admin.com" && pass.text == "admin") {
      _sharedpref.setString('email', email.text);
      _sharedpref.setString('cat', "admin");
      _navigationService.clearStackAndShow(Routes.adminView);
      _navigationService.replaceWithTransition(const AdminView(),
          routeName: Routes.adminView, transitionStyle: Transition.rightToLeft);
    } else {
      try {
        displayprogress(context);
        // UserCredential credential = await _firebase.auth
        //     .signInWithEmailAndPassword(email: email.text, password: pass.text);
        // if (credential.user!.emailVerified) {
        var result = _firebase.messaging.getToken().then((value) {
          return ApiHelper.login(
              email.text, pass.text, value.toString(), context);
        });
        result.then((value) {
          String cat = value['cat'] ?? "";

          _sharedpref.setString('name', value['name']);
          _sharedpref.setString('number', value['number']);
          _sharedpref.setString('email', value['email']);
          _sharedpref.setString('cat', cat);
          _sharedpref.setString('img', value['img']);
          _sharedpref.setString('deviceid', value['deviceid']);

          _sharedpref.setString("auth", 'true');
          hideprogress(context);

          if (cat == 'user') {
            _navigationService.clearStackAndShow(Routes.userView);
            _navigationService.replaceWithTransition(const UserView(),
                routeName: Routes.userView,
                transitionStyle: Transition.rightToLeft);
          } else {
            if (value['status'] == "false") {
              show_snackbar(context, "Not approved by admin");
            } else {
              if (cat == 'seller') {
                _navigationService.clearStackAndShow(Routes.sellerView);
                _navigationService.replaceWithTransition(const SellerView(),
                    routeName: Routes.sellerView,
                    transitionStyle: Transition.rightToLeft);
              } else {
                _navigationService.clearStackAndShow(Routes.shopkeeperView);
                _navigationService.replaceWithTransition(const ShopkeeperView(),
                    routeName: Routes.shopkeeperView,
                    transitionStyle: Transition.rightToLeft);
              }
            }
          }
        });
        // } else {
        //   hideprogress(context);
        //   show_snackbar(context, "Email Not Verified");
        // }
      } on FirebaseAuthException catch (e) {
        hideprogress(context);
        if (e.code == 'wrong-password') {
          show_snackbar(context, 'The password provided is wrong');
        } else if (e.code == 'user-not-found') {
          show_snackbar(context, 'No user found for that email');
        } else {
          show_snackbar(context, "try again later");
        }
      }
    }
  }

  void singup() {
    _navigationService.navigateWithTransition(const SignupView(),
        routeName: Routes.signupView, transitionStyle: Transition.rightToLeft);
  }

  Future<void> forgetpassword(BuildContext context) async {
    if (email.text.isEmpty) {
      show_snackbar(context, "Fill Email");
    } else {
      await _firebase.auth.sendPasswordResetEmail(email: email.text);
      show_snackbar(context, "Forget Password Mail has been send");
    }
  }
}
