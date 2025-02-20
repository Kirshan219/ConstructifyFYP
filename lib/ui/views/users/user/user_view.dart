import 'package:cached_network_image/cached_network_image.dart';
import 'package:constructify/ui/widgets/common/booking/booking.dart';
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
import '../../../widgets/common/addservice/addservice.dart';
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
        btn("Broad cast", "assets/broadcast.png", context),
        // btn("Auction", "assets/auction.png"),
        verticalSpaceSmall,
        Row(
          children: [
            cat(context, viewModel, "Services"),
            cat(context, viewModel, "Product"),
          ],
        ),
        verticalSpaceSmall,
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
                        if (snapshot.data[index]['number']['status'] ==
                            "true") {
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

  Widget cat(BuildContext context, UserViewModel viewModel, String title) {
    return InkWell(
      onTap: () {
        viewModel.type = title == "Services" ? "s" : "p";
        viewModel.notifyListeners();
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  offset: const Offset(2, 2),
                  blurRadius: 2,
                  spreadRadius: 1,
                  color: viewModel.type == (title == "Services" ? "s" : "p")
                      ? red
                      : getColorWithOpacity(red, 0.1))
            ],
            color: Theme.of(context).scaffoldBackgroundColor),
        child: Column(
          children: [
            text_helper(
              data: title,
              fontWeight: FontWeight.bold,
            )
          ],
        ),
      ),
    );
  }

  Widget listdata(BuildContext context, AsyncSnapshot snapshot, int index,
      UserViewModel viewModel) {
    return viewModel.type == snapshot.data[index]['number']['type']
        ? Container(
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
                      placeholder: (context, url) =>
                          displaysimpleprogress(context),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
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
                rowtext(
                    Iconsax.money5, snapshot.data[index]['number']['price']),
                verticalSpaceMedium,
                Row(
                  children: [
                    button_helper(
                        onpress: () =>
                            confirmbookin(context, viewModel, snapshot, index),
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
                    button_helper(
                        onpress: () => viewModel
                            .chat(snapshot.data[index]['user'][0]['email']),
                        color: black,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Iconsax.book),
                            horizontalSpaceTiny,
                            text_helper(
                                data: "Chat",
                                fontWeight: FontWeight.bold,
                                size: fontSize14),
                          ],
                        )),
                  ],
                ),
                button_helper(
                    onpress: () {},
                    color: black,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Iconsax.book),
                        horizontalSpaceTiny,
                        text_helper(
                            data: "Rate Now",
                            fontWeight: FontWeight.bold,
                            size: fontSize14),
                      ],
                    )),
              ],
            ),
          )
        : const SizedBox.shrink();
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
            child: Booking(snapshot: snapshot, index: index),
          );
        });
  }

  Widget btn(String text, String img, BuildContext context) {
    return InkWell(
      onTap: () => addservice(context, {}),
      child: Container(
        width: screenWidth(context),
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: [getColorWithOpacity(red, 0.3), red],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: red.withOpacity(0.3),
              offset: const Offset(0, 4),
              blurRadius: 6,
            )
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(img, width: 30, height: 30),
            horizontalSpaceMedium,
            text_helper(
              data: text,
              fontWeight: FontWeight.bold,
              size: fontSize16,
            )
          ],
        ),
      ),
    );
  }

  void addservice(BuildContext context, Map data) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return Addservice(
            data: data,
            type: "b",
          );
        });
  }

  @override
  UserViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      UserViewModel();
}
