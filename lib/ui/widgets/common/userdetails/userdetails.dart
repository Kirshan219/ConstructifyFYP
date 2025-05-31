import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../../common/app_colors.dart';
import '../../../common/customwidget/button_helper.dart';
import '../../../common/customwidget/snakbar_helper.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../common/ui_helpers.dart';
import 'userdetails_model.dart';

class Userdetails extends StackedView<UserdetailsModel> {
  const Userdetails({super.key});

  @override
  Widget builder(
    BuildContext context,
    UserdetailsModel viewModel,
    Widget? child,
  ) {
    return InkWell(
      onTap: () => namebottom(context, viewModel),
      child: Container(
          width: screenWidth(context),
          height: 70,
          margin: const EdgeInsetsDirectional.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: red,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsetsDirectional.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: getColorWithOpacity(white, 0.5)),
                  child: const Icon(
                    Icons.menu,
                  ),
                ),
                horizontalSpaceSmall,
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    text_helper(
                        data: viewModel.sharedpref.readString('name'),
                        fontWeight: FontWeight.bold,
                        color: white,
                        size: fontSize14),
                    text_helper(
                        data: viewModel.sharedpref.readString('number'),
                        color: white,
                        size: fontSize12),
                  ],
                ),
              ],
            ),
          )),
    );
  }

  void namebottom(BuildContext context, UserdetailsModel viewModel) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return SizedBox(
            width: screenWidth(context),
            height: screenHeightCustom(context, 0.9),
            child: ListView(
              children: [
                CachedNetworkImage(
                  imageUrl: viewModel.sharedpref.readString('img'),
                  imageBuilder: (context, imageProvider) => ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsetsDirectional.all(2),
                      color: white,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: screenWidthCustom(context, 0.5),
                          height: screenWidthCustom(context, 0.5),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  placeholder: (context, url) => displaysimpleprogress(context),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
                Container(
                  width: screenWidth(context),
                  decoration: BoxDecoration(
                      color: getColorWithOpacity(red, 0.1),
                      borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsetsDirectional.all(10),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      button_helper(
                          onpress: () => viewModel.logout(),
                          width: screenWidth(context),
                          child: rowtext(Icons.logout, "Logout")),
                      button_helper(
                          onpress: () => viewModel.allchats(),
                          width: screenWidth(context),
                          child: rowtext(Icons.wallet, "Chats")),
                      button_helper(
                          onpress: () => viewModel.allorders(),
                          width: screenWidth(context),
                          child: rowtext(Icons.card_travel, "Orders")),
                      button_helper(
                          onpress: () => viewModel.wishlist(),
                          width: screenWidth(context),
                          child: rowtext(Icons.bookmark, "Wishlist")),

                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: getColorWithOpacity(red, 0.1),
                      borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsetsDirectional.all(10),
                  padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
                  child: Column(
                    children: [
                      rowdata('name', viewModel.sharedpref.readString('name'),
                          context),
                      rowdata('number',
                          viewModel.sharedpref.readString('number'), context),
                      rowdata('email', viewModel.sharedpref.readString('email'),
                          context),
                    ],
                  ),
                )
              ],
            ),
          );
        });
  }

  Widget rowdata(String title, String des, BuildContext context) {
    return Container(
      width: screenWidth(context),
      decoration:
          BoxDecoration(color: white, borderRadius: BorderRadius.circular(10)),
      padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
      margin: const EdgeInsetsDirectional.only(bottom: 10),
      child: Row(
        children: [
          text_helper(
              data: title, fontWeight: FontWeight.bold, size: fontSize14),
          horizontalSpaceMedium,
          Expanded(
            child: text_helper(
                data: des, textAlign: TextAlign.start, size: fontSize14),
          ),
        ],
      ),
    );
  }

  Widget rowtext(IconData iconData, String text) {
    return Row(
      children: [
        Icon(iconData),
        horizontalSpaceSmall,
        Expanded(
          child: text_helper(
              data: text,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.start,
              size: fontSize12),
        ),
      ],
    );
  }

  @override
  UserdetailsModel viewModelBuilder(
    BuildContext context,
  ) =>
      UserdetailsModel();
}
