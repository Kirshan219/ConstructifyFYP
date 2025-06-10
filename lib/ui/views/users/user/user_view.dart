import 'package:animated_rating_stars/animated_rating_stars.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:constructify/ui/widgets/common/booking/booking.dart';
import 'package:flutter/material.dart';
import 'package:googleapis/apigeeregistry/v1.dart';
import 'package:iconsax/iconsax.dart';
import 'package:outline_search_bar/outline_search_bar.dart';
import 'package:stacked/stacked.dart';

import '../../../common/apihelper/apihelper.dart';
import '../../../common/app_colors.dart';
import '../../../common/customwidget/button_helper.dart';
import '../../../common/customwidget/snakbar_helper.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../common/customwidget/text_view_helper.dart';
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
        btn("Broad cast", "assets/broadcast.png", context, "b"),
        // btn("Auction", "assets/auction.png", context, "a"),
        verticalSpaceSmall,
        Row(
          children: [
            cat(context, viewModel, "Services"),
            cat(context, viewModel, "Product"),
            cat(context, viewModel, "Auction"),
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
        viewModel.type = title == "Services"
            ? "s"
            : title == "Auction"
                ? "a"
                : "p";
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
                  color: viewModel.type ==
                          (title == "Services"
                              ? "s"
                              : title == "Auction"
                                  ? "a"
                                  : "p")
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
                    Expanded(
                      child: Column(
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
                      ),
                    ),
                    horizontalSpaceSmall,
                    FutureBuilder(
                      future: ApiHelper.allwishlistbyuid(
                          viewModel.sharedpref.readString("email")),
                      builder: (BuildContext context, AsyncSnapshot snapshot2) {
                        if (snapshot2.hasData) {
                          bool check = false;
                          Map d = {};
                          snapshot2.data.forEach((element) {
                            check = element['sid'] ==
                                snapshot.data[index]['number']['_id'];
                            d = element;
                            return;
                          });
                          return InkWell(
                              onTap: () {
                                if (check) {
                                  ApiHelper.deletewishlist(d['_id'], context);
                                } else {
                                  ApiHelper.registerwishlist(
                                      viewModel.sharedpref.readString("email"),
                                      snapshot.data[index]['number']['_id'],
                                      context);
                                }
                                viewModel.notifyListeners();
                              },
                              child: Icon(
                                  !check
                                      ? Icons.bookmark_add_outlined
                                      : Icons.bookmark,
                                  color: Colors.orange));
                        } else if (snapshot.hasError) {
                          return const Icon(
                            Icons.error,
                          );
                        } else {
                          return displaysimpleprogress(context);
                        }
                      },
                    ),
                    horizontalSpaceSmall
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
                FutureBuilder(
                  future: ApiHelper.allratingbydid(
                      snapshot.data[index]['number']['number']),
                  builder: (BuildContext context, AsyncSnapshot snapshot) {
                    if (snapshot.hasData) {
                      if (snapshot.data.toString() == '[]') {
                        return const SizedBox.shrink();
                      } else {
                        int lenth = snapshot.data.length;
                        double total = 0;
                        snapshot.data.forEach((element) {
                          total += double.parse(element['rating'].toString());
                        });
                        return AnimatedRatingStars(
                          initialRating: total / lenth,
                          minRating: 0.0,
                          maxRating: 5.0,
                          filledColor: Colors.amber,
                          emptyColor: Colors.grey,
                          filledIcon: Icons.star,
                          halfFilledIcon: Icons.star_half,
                          emptyIcon: Icons.star_border,
                          onChanged: (double rating) {},
                          displayRatingValue: true,
                          interactiveTooltips: true,
                          customFilledIcon: Icons.star,
                          customHalfFilledIcon: Icons.star_half,
                          customEmptyIcon: Icons.star_border,
                          starSize: 20,
                          animationDuration: const Duration(milliseconds: 300),
                          animationCurve: Curves.easeInOut,
                          readOnly: true,
                        );
                      }
                    } else if (snapshot.hasError) {
                      return const Icon(
                        Icons.error,
                      );
                    } else {
                      return displaysimpleprogress(context);
                    }
                  },
                ),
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
                    onpress: () => review(context, index, snapshot),
                    color: black,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Iconsax.repeate_music1),
                        horizontalSpaceTiny,
                        text_helper(
                            data: "Review",
                            fontWeight: FontWeight.bold,
                            size: fontSize14),
                      ],
                    )),
                button_helper(
                    onpress: () =>
                        addreview(context, index, snapshot, viewModel),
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

  void addreview(BuildContext context, int index, AsyncSnapshot snapshot,
      UserViewModel viewModel) {
    TextEditingController message = TextEditingController();
    double a = 0;
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  text_helper(
                    data: "Add Review",
                    size: fontSize18,
                    fontWeight: FontWeight.bold,
                  ),
                  verticalSpaceSmall,
                  text_view_helper(
                      hint: "Enter your review ", controller: message),
                  AnimatedRatingStars(
                    initialRating: 0,
                    minRating: 0.0,
                    maxRating: 5.0,
                    filledColor: Colors.amber,
                    emptyColor: Colors.grey,
                    filledIcon: Icons.star,
                    halfFilledIcon: Icons.star_half,
                    emptyIcon: Icons.star_border,
                    onChanged: (double rating) {
                      a = rating;
                    },
                    displayRatingValue: true,
                    interactiveTooltips: true,
                    customFilledIcon: Icons.star,
                    customHalfFilledIcon: Icons.star_half,
                    customEmptyIcon: Icons.star_border,
                    starSize: 20,
                    animationDuration: const Duration(milliseconds: 300),
                    animationCurve: Curves.easeInOut,
                  ),
                  verticalSpaceMedium,
                  button_helper(
                      onpress: () async {
                        if (message.text.toString().isEmpty || a == 0) {
                          show_snackbar(context, "Fill all fields");
                        } else {
                          displayprogress(context);
                          await ApiHelper.registerrating(
                            viewModel.sharedpref.readString("number"),
                            snapshot.data[index]['user'][0]['number'],
                            a.toString(),
                            message.text,
                          );
                          hideprogress(context);
                          Navigator.pop(context);
                        }
                      },
                      color: red,
                      width: screenWidthCustom(context, 1),
                      child: text_helper(
                        data: "Add Review",
                        color: white,
                        size: fontSize14,
                        fontWeight: FontWeight.bold,
                      ))
                ],
              ),
            ),
          );
        });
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

  Widget btn(String text, String img, BuildContext context, String type) {
    return InkWell(
      onTap: () => addservice(context, {}, type),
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

  void addservice(BuildContext context, Map data, String type) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return Addservice(
            data: data,
            type: type,
          );
        });
  }

  void review(BuildContext context, int index, AsyncSnapshot snapshot) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return Container(
            height: screenHeightCustom(context, 0.5),
            color: Colors.white,
            child: FutureBuilder(
              future: ApiHelper.allratingbydid(
                  snapshot.data[index]['number']['number']),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.hasData) {
                  if (snapshot.data.toString() == '[]') {
                    return const SizedBox.shrink();
                  } else {
                    return ListView.builder(
                      itemCount: snapshot.data.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                            padding: const EdgeInsets.all(10),
                            margin: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  offset: const Offset(0, 4),
                                  blurRadius: 6,
                                )
                              ],
                            ),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  FutureBuilder(
                                    future: ApiHelper.findonenumber(
                                        snapshot.data[index]['uid']),
                                    builder: (BuildContext context,
                                        AsyncSnapshot snapshot2) {
                                      if (snapshot2.hasData) {
                                        if (snapshot2.data.toString() == '[]') {
                                          return SizedBox();
                                        } else {
                                          return Row(
                                            children: [
                                              CachedNetworkImage(
                                                imageUrl: snapshot2.data['img'],
                                                imageBuilder:
                                                    (context, imageProvider) =>
                                                        ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(50),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    child: Container(
                                                      width: screenWidthCustom(
                                                          context, 0.15),
                                                      height: screenWidthCustom(
                                                          context, 0.15),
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
                                                    displaysimpleprogress(
                                                        context),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        const Icon(Icons.error),
                                              ),
                                              horizontalSpaceSmall,
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  text_helper(
                                                    data:
                                                        snapshot2.data['name'],
                                                    size: fontSize14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  text_helper(
                                                    data: snapshot2
                                                        .data['number'],
                                                    size: fontSize10,
                                                  ),
                                                  text_helper(
                                                    data:
                                                        snapshot2.data['email'],
                                                    size: fontSize10,
                                                  ),
                                                ],
                                              )
                                            ],
                                          );
                                        }
                                      } else if (snapshot2.hasError) {
                                        return const Icon(
                                          Icons.error,
                                        );
                                      } else {
                                        return displaysimpleprogress(context);
                                      }
                                    },
                                  ),
                                  verticalSpaceMedium,
                                  text_helper(
                                      data: snapshot.data[index]['review'],
                                      fontWeight: FontWeight.bold,
                                      textAlign: TextAlign.start,
                                      size: fontSize18),
                                ]));
                      },
                    );
                  }
                } else if (snapshot.hasError) {
                  return const Icon(
                    Icons.error,
                  );
                } else {
                  return displaysimpleprogress(context);
                }
              },
            ),
          );
        });
  }

  @override
  UserViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      UserViewModel();
}
