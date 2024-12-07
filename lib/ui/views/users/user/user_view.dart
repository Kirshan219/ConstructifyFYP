import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:outline_search_bar/outline_search_bar.dart';
import 'package:stacked/stacked.dart';

import '../../../common/apihelper/apihelper.dart';
import '../../../common/app_colors.dart';
import '../../../common/customwidget/button_helper.dart';
import '../../../common/customwidget/snakbar_helper.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../common/ui_helpers.dart';
import '../../../widgets/common/userdetails/userdetails.dart';
import 'user_viewmodel.dart';

class UserView extends StackedView<UserViewModel> {
  const UserView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    UserViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
        body: SafeArea(
            child: Column(
      children: [
        const Userdetails(),
        OutlineSearchBar(
          margin: const EdgeInsets.fromLTRB(10, 8, 10, 0),
          borderRadius: BorderRadius.circular(10),
          borderWidth: 2,
          hintText: "LookingFor",
          ignoreSpecialChar: true,
          textEditingController: viewModel.search,
          onKeywordChanged: (String val) {
            viewModel.notifyListeners();
          },
        ),
        verticalSpaceSmall,
        Row(
          children: [
            btn("Broad cast", "assets/broadcast.png"),
            btn("Auction", "assets/auction.png"),
          ],
        ),
        Expanded(
          child: FutureBuilder(
            future: ApiHelper.getservice(),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              if (snapshot.hasData) {
                return ListView.builder(
                  itemCount: snapshot.data.length,
                  itemBuilder: (BuildContext context, int index) {
                    if (viewModel.search.text.isEmpty) {
                      if (snapshot.data[index]['number']['status'] == "true") {
                        return listdata(context, snapshot, index, viewModel);
                      } else {
                        return const SizedBox.shrink();
                      }
                    } else {
                      if (snapshot.data[index]['number']['title']
                          .toLowerCase()
                          .contains(viewModel.search.text.toLowerCase())) {
                        if (snapshot.data[index]['number']['status'] == "true") {
                          return listdata(context, snapshot, index, viewModel);
                        } else {
                          return const SizedBox.shrink();
                        }
                      } else {
                        return const SizedBox.shrink();
                      }
                    }
                  },
                );
              } else if (snapshot.hasError) {
                return const Icon(
                  Icons.error,
                );
              } else {
                return displaysimpleprogress(context);
              }
            },
          ),
        )
      ],
    )));
  }

  Widget listdata(BuildContext context, AsyncSnapshot snapshot, int index,
      UserViewModel viewModel) {
    return Container(
      width: screenWidth(context),
      padding: const EdgeInsetsDirectional.all(10),
      margin: const EdgeInsetsDirectional.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: white,
          boxShadow: [
            BoxShadow(
                offset: const Offset(2, 2),
                color: getColorWithOpacity(red, 0.2),
                blurRadius: 2,
                spreadRadius: 2)
          ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CachedNetworkImage(
                imageUrl: snapshot.data[index]['user'][0]['img'],
                imageBuilder: (context, imageProvider) => ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: screenWidthCustom(context, 0.15),
                      height: screenWidthCustom(context, 0.15),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                placeholder: (context, url) => displaysimpleprogress(context),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
              horizontalSpaceSmall,
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text_helper(
                    data: snapshot.data[index]['user'][0]['name'],
                    size: fontSize14,
                    fontWeight: FontWeight.bold,
                  ),
                  text_helper(
                    data: snapshot.data[index]['user'][0]['number'],
                    size: fontSize10,
                  ),
                  text_helper(
                    data: snapshot.data[index]['user'][0]['email'],
                    size: fontSize10,
                  ),
                ],
              )
            ],
          ),
          verticalSpaceSmall,
          Container(
            width: screenWidth(context),
            color: red,
            height: 2,
          ),
          verticalSpaceSmall,
          text_helper(
            data: snapshot.data[index]['number']['title'],
            size: fontSize18,
            fontWeight: FontWeight.bold,
          ),
          text_helper(
            data: snapshot.data[index]['number']['des'],
            size: fontSize12,
            textAlign: TextAlign.start,
          ),
          verticalSpaceTiny,
          rowtext(Iconsax.money5, snapshot.data[index]['number']['price']),
          verticalSpaceMedium,
          button_helper(
              onpress: () => confirmbookin(context, viewModel, snapshot, index),
              width: screenWidth(context),
              color: black,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Iconsax.book),
                  horizontalSpaceTiny,
                  text_helper(
                      data: "Book now",
                      fontWeight: FontWeight.bold,
                      size: fontSize14),
                ],
              )),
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

  void confirmbookin(BuildContext context, UserViewModel viewModel,
      AsyncSnapshot snapshot, int index) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            backgroundColor: white,
            child: Container(
              width: screenWidth(context),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  text_helper(
                    data: "Are you sure you want to book this service?",
                    size: fontSize14,
                    fontWeight: FontWeight.bold,
                  ),
                  verticalSpaceSmall,
                  button_helper(
                      onpress: () => viewModel.book(
                          context,
                          snapshot.data[index]['user'][0]['number'],
                          snapshot.data[index]['number']['_id'],
                          int.parse(snapshot.data[index]['number']['price'])),
                      width: screenWidth(context),
                      child: text_helper(
                          data: "Confirm Booking",
                          fontWeight: FontWeight.bold,
                          size: fontSize14)),
                ],
              ),
            ),
          );
        });
  }

  Widget btn(String text, String img) {
    return InkWell(
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10), color: Colors.amber),
        child: Column(
          children: [
            Image.asset(img, width: 50, height: 50),
            verticalSpaceSmall,
            text_helper(
              data: text,
              fontWeight: FontWeight.bold,
              size: fontSize10,
            )
          ],
        ),
      ),
    );
  }

  @override
  UserViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      UserViewModel();
}
