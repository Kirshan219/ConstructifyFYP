import 'package:cached_network_image/cached_network_image.dart';
import 'package:constructify/ui/common/ui_helpers.dart';
import 'package:constructify/ui/widgets/common/orders/orders.dart';
import 'package:constructify/ui/widgets/common/userdetails/userdetails.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:stacked/stacked.dart';

import '../../../common/apihelper/apihelper.dart';
import '../../../common/app_colors.dart';
import '../../../common/customwidget/button_helper.dart';
import '../../../common/customwidget/snakbar_helper.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../widgets/common/addservice/addservice.dart';
import 'seller_viewmodel.dart';

class SellerView extends StackedView<SellerViewModel> {
  const SellerView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    SellerViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
        body: SafeArea(
            child: Column(
          children: [
            const Userdetails(),
            verticalSpaceSmall,
            Expanded(
              child: DefaultTabController(
                length: 3,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsetsDirectional.all(0),
                      margin:
                          const EdgeInsetsDirectional.fromSTEB(10, 0, 10, 5),
                      decoration: BoxDecoration(
                          color: getColorWithOpacity(red, 0.1),
                          borderRadius: BorderRadius.circular(10)),
                      child: TabBar(
                        dividerHeight: 0,
                        indicatorColor: red,
                        tabs: viewModel.tabs,
                        unselectedLabelColor: black,
                        labelColor: red,
                        onTap: (index) {
                          viewModel.currentindex = index;
                          viewModel.notifyListeners();
                        },
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          Tab0(viewModel, context),
                          Tab1(viewModel, context, 'b'),
                          // Tab1(viewModel, context, 'a'),
                          Tab2(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        )),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              onPressed: () => addservice(context, {}, "p"),
              child: const Icon(
                Icons.miscellaneous_services_outlined,
                size: 30,
              ),
            ),
            verticalSpaceSmall,
            FloatingActionButton(
              onPressed: () => addservice(context, {}, "a"),
              child: const Icon(
                Icons.ac_unit,
                size: 30,
              ),
            ),
            verticalSpaceSmall,
            FloatingActionButton(
              onPressed: () => addservice(context, {}, "s"),
              child: const Icon(
                Icons.production_quantity_limits,
                size: 30,
              ),
            ),
          ],
        ));
  }

  void addservice(BuildContext context, Map data, String typee) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return Addservice(
            type: typee,
            data: data,
          );
        });
  }

  Widget Tab0(SellerViewModel viewModel, BuildContext context) {
    return FutureBuilder(
      future: ApiHelper.getservices(viewModel.sharedpref.readString('number')),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasData) {
          if (snapshot.data.toString() == '[]') {
            return Center(
              child: text_helper(data: "No Data", size: fontSize14),
            );
          } else {
            return ListView.builder(
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () => addservice(context, snapshot.data[index] as Map,
                      snapshot.data[index]['type']),
                  child: Container(
                    width: screenWidth(context),
                    margin: const EdgeInsetsDirectional.symmetric(
                        vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              spreadRadius: 2,
                              blurRadius: 2,
                              offset: const Offset(3, 3),
                              color: getColorWithOpacity(red, 0.2))
                        ],
                        color: white),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                text_helper(
                                    data: snapshot.data[index]['type'] == "p"
                                        ? "Product"
                                        : snapshot.data[index]['type'] == "a"
                                            ? "Auction"
                                            : "Service",
                                    size: fontSize10),
                                text_helper(
                                    data: snapshot.data[index]['title']
                                        .toString(),
                                    fontWeight: FontWeight.bold,
                                    size: fontSize18),
                                text_helper(
                                    data:
                                        snapshot.data[index]['des'].toString(),
                                    textAlign: TextAlign.start,
                                    size: fontSize12),
                                verticalSpaceTiny,
                                rowtext(Iconsax.money5,
                                    snapshot.data[index]['price'].toString()),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: screenWidthCustom(context, 0.2),
                          height: 100,
                          color: black,
                          child: const Center(
                              child: Icon(
                            Iconsax.edit,
                            color: white,
                          )),
                        ),
                        Container(
                          width: screenWidthCustom(context, 0.2),
                          height: 100,
                          color: red,
                          child: const Center(child: Icon(Icons.delete)),
                        )
                      ],
                    ),
                  ),
                );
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
    );
  }

  Widget Tab1(SellerViewModel viewModel, BuildContext context, String type) {
    return FutureBuilder(
      future: ApiHelper.getservice(),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasData) {
          return ListView.builder(
            itemCount: snapshot.data.length,
            itemBuilder: (BuildContext context, int index) {
              if (snapshot.data[index]['number']['status'] == "true") {
                return listdata(context, snapshot, index, viewModel, type);
              } else {
                return const SizedBox.shrink();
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
    );
  }

  Widget Tab2() {
    return Orders(
      servant: true,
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
          text_helper(data: des, size: fontSize14),
        ],
      ),
    );
  }

  Widget listdata(BuildContext context, AsyncSnapshot snapshot, int index,
      SellerViewModel viewModel, String type) {
    return type == snapshot.data[index]['number']['type']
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
          )
        : const SizedBox.shrink();
  }

  @override
  SellerViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      SellerViewModel();
}
