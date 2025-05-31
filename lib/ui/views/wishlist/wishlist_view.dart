import 'package:animated_rating_stars/animated_rating_stars.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:constructify/ui/common/apihelper/apihelper.dart';
import 'package:constructify/ui/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:googleapis/apigeeregistry/v1.dart';
import 'package:iconsax/iconsax.dart';
import 'package:stacked/stacked.dart';

import '../../common/customwidget/button_helper.dart';
import '../../common/customwidget/snakbar_helper.dart';
import '../../common/customwidget/text_helper.dart';
import '../../common/ui_helpers.dart';
import '../../widgets/common/booking/booking.dart';
import 'wishlist_viewmodel.dart';

class WishlistView extends StackedView<WishlistViewModel> {
  const WishlistView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    WishlistViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
        backgroundColor: white,
        appBar: AppBar(
            title: text_helper(
          data: "Wishlist",
          fontWeight: FontWeight.bold,
        )),
        body: SafeArea(
          child: FutureBuilder(
            future: ApiHelper.allwishlistbyuid(
                viewModel.sharedpref.readString("email")),
            builder: (BuildContext context, AsyncSnapshot snapshot2) {
              if (snapshot2.hasData) {
                if (snapshot2.data.toString() == '[]') {
                  return Center(
                    child: text_helper(
                      data: "No Data",
                    ),
                  );
                } else {
                  return ListView.builder(
                    itemCount: snapshot2.data.length,
                    itemBuilder: (BuildContext context, int index) {
                      return FutureBuilder(
                        future: ApiHelper.getoneservice(
                            snapshot2.data[index]['sid']),
                        builder:
                            (BuildContext context, AsyncSnapshot snapshot) {
                          if (snapshot.hasData) {
                            if (snapshot.data.toString() == '[]') {
                              return const SizedBox.shrink();
                            } else {
                              return listdata(context, snapshot, viewModel);
                            }
                          } else if (snapshot.hasError) {
                            return const Icon(
                              Icons.error,
                            );
                          } else {
                            return displaysimpleprogress(context);
                          }
                        },
                      );
                    },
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
        ));
  }

  Widget listdata(BuildContext context, AsyncSnapshot snapshot,
      WishlistViewModel viewModel) {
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
          FutureBuilder(
            future: ApiHelper.findonenumber(snapshot.data["number"]),
            builder: (BuildContext context, AsyncSnapshot snapshot3) {
              if (snapshot3.hasData) {
                if (snapshot3.data.toString() == '[]') {
                  return const SizedBox.shrink();
                } else {
                  return Row(
                    children: [
                      CachedNetworkImage(
                        imageUrl: snapshot3.data['img'],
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
                              data: snapshot3.data['name'],
                              size: fontSize14,
                              fontWeight: FontWeight.bold,
                            ),
                            text_helper(
                              data: snapshot3.data['number'],
                              size: fontSize10,
                            ),
                            text_helper(
                              data: snapshot3.data['email'],
                              size: fontSize10,
                            ),
                          ],
                        ),
                      ),
                      horizontalSpaceSmall,
                      FutureBuilder(
                        future: ApiHelper.allwishlistbyuid(
                            viewModel.sharedpref.readString("email")),
                        builder:
                            (BuildContext context, AsyncSnapshot snapshot2) {
                          if (snapshot2.hasData) {
                            bool check = false;
                            Map d = {};
                            snapshot2.data.forEach((element) {
                              check = element['sid'] == snapshot.data['_id'];
                              d = element;
                              return;
                            });
                            return InkWell(
                                onTap: () {
                                  if (check) {
                                    ApiHelper.deletewishlist(d['_id'], context);
                                  } else {
                                    ApiHelper.registerwishlist(
                                        viewModel.sharedpref
                                            .readString("email"),
                                        snapshot.data['number']['_id'],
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
                  );
                }
              } else if (snapshot3.hasError) {
                return const Icon(
                  Icons.error,
                );
              } else {
                return displaysimpleprogress(context);
              }
            },
          ),
          verticalSpaceSmall,
          Container(
            width: screenWidth(context),
            color: red,
            height: 2,
          ),
          verticalSpaceSmall,
          text_helper(
            data: snapshot.data['title'],
            size: fontSize18,
            fontWeight: FontWeight.bold,
          ),
          text_helper(
            data: snapshot.data['des'],
            size: fontSize12,
            textAlign: TextAlign.start,
          ),
          verticalSpaceTiny,
          rowtext(Iconsax.money5, snapshot.data['price']),
          FutureBuilder(
            future: ApiHelper.allratingbydid(snapshot.data['number']),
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
                      viewModel.chat(snapshot.data['user'][0]['email']),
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
  WishlistViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      WishlistViewModel();
}
