import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:stacked/stacked.dart';

import '../../../../app/app.locator.dart';
import '../../../../services/sharedpref_service.dart';

class SellerViewModel extends BaseViewModel {
  final sharedpref = locator<SharedprefService>();

  int currentindex = 0;
  final List<Tab> tabs = [
    const Tab(
      icon: Icon(Iconsax.home),
    ),
    const Tab(
      icon: Icon(Iconsax.send),
    ),
  ];
}
