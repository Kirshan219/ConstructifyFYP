import 'package:cached_network_image/cached_network_image.dart';
import 'package:constructify/app/app.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../../common/apihelper/apihelper.dart';
import '../../../common/app_colors.dart';
import '../../../common/customwidget/button_helper.dart';
import '../../../common/customwidget/snakbar_helper.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../common/ui_helpers.dart';
import 'orders_model.dart';

class Orders extends StackedView<OrdersModel> {
  Orders({super.key, this.servant = false, this.admin = false});
  bool servant;
  bool admin;

  @override
  Widget builder(
    BuildContext context,
    OrdersModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: !servant ? AppBar() : null,
      body: SafeArea(
        child: Column(
          children: [
            verticalSpaceSmall,
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: text_helper(
                  data: "All Orders",
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Row(children: [
              btn("all", viewModel),
              btn("new", viewModel),
              btn("cancel", viewModel),
              btn("old", viewModel),
            ]),
            Expanded(
              child: FutureBuilder(
                future: admin
                    ? ApiHelper.allbooking()
                    : servant
                        ? ApiHelper.allbookingbysid(
                            viewModel.sharedpref.readString('number'))
                        : ApiHelper.allbookingbyuid(
                            viewModel.sharedpref.readString('number')),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        if (snapshot.data![index]['isstatus'] == 'true') {
                          if (viewModel.val == 'all') {
                            return listdatamain(
                                context, snapshot, index, viewModel);
                          } else {
                            if (viewModel.val ==
                                snapshot.data![index]['status']) {
                              return listdatamain(
                                  context, snapshot, index, viewModel);
                            } else {
                              return const SizedBox.shrink();
                            }
                          }
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    );
                  } else if (snapshot.hasError) {
                    return const Icon(
                      Icons.error,
                      color: Colors.grey,
                    );
                  } else {
                    return displaysimpleprogress(context);
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget listdatamain(BuildContext context, AsyncSnapshot snapshot, int index,
      OrdersModel viewModel) {
    return Container(
      width: screenWidth(context),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              userdata(snapshot.data[index]['uid']),
              userdata(snapshot.data[index]['sid']),
            ],
          ),
          verticalSpaceSmall,
          servantdata(snapshot.data[index]['sverid']),
          verticalSpaceSmall,
          text_helper(
              data: "Auction Prize: " + snapshot.data[index]['notes'],
              fontWeight: FontWeight.bold,
              size: fontSize12),
          text_helper(
              data: snapshot.data[index]['date'].toString().substring(0, 10),
              size: fontSize12),
          !admin
              ? Row(
                  children: [
                    servant
                        ? snapshot.data[index]['status'] == "new"
                            ? button_helper(
                                onpress: () => viewModel.cancel(
                                    snapshot.data[index]['_id'], "old"),
                                color: Colors.amber,
                                child: text_helper(
                                  data: "Done",
                                  size: fontSize14,
                                  fontWeight: FontWeight.bold,
                                ))
                            : const SizedBox.shrink()
                        : snapshot.data[index]['status'] == "new"
                            ? button_helper(
                                onpress: () => viewModel.cancel(
                                    snapshot.data[index]['_id'], "cancel"),
                                color: Colors.amber,
                                child: text_helper(
                                  data: "cancel",
                                  size: fontSize14,
                                  fontWeight: FontWeight.bold,
                                ))
                            : const SizedBox.shrink()
                  ],
                )
              : const SizedBox.shrink()
        ],
      ),
    );
  }

  Widget userdata(String num) {
    return FutureBuilder(
      future: ApiHelper.findonenumber(num),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasData) {
          return Container(
            width: screenWidthCustom(context, 0.4),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: getColorWithOpacity(Colors.amber, 0.2)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CachedNetworkImage(
                  imageUrl: snapshot.data['img'],
                  imageBuilder: (context, imageProvider) => ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: screenWidthCustom(context, 0.1),
                        height: screenWidthCustom(context, 0.1),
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
                verticalSpaceTiny,
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    text_helper(
                      data: snapshot.data['name'],
                      size: fontSize14,
                      fontWeight: FontWeight.bold,
                    ),
                    text_helper(
                      data: snapshot.data['number'],
                      size: fontSize10,
                    ),
                  ],
                )
              ],
            ),
          );
        } else if (snapshot.hasError) {
          return const Icon(
            Icons.error,
            color: Colors.grey,
          );
        } else {
          return displaysimpleprogress(context);
        }
      },
    );
  }

  Widget servantdata(String id) {
    return FutureBuilder(
      future: ApiHelper.getoneservice(id),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasData) {
          return Container(
            width: screenWidth(context),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: getColorWithOpacity(Colors.amber, 0.2)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                text_helper(
                  data: snapshot.data['title'],
                  size: fontSize14,
                  fontWeight: FontWeight.bold,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    rowtext(Icons.currency_exchange, snapshot.data['price']),
                  ],
                ),
              ],
            ),
          );
        } else if (snapshot.hasError) {
          return const Icon(
            Icons.error,
            color: Colors.grey,
          );
        } else {
          return displaysimpleprogress(context);
        }
      },
    );
  }

  Widget rowtext(IconData iconData, String text) {
    return Column(
      children: [
        Icon(iconData),
        verticalSpaceTiny,
        text_helper(
            data: text,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.start,
            size: fontSize12),
      ],
    );
  }

  Widget btn(String title, OrdersModel viewModel) {
    return InkWell(
      onTap: () {
        viewModel.val = title;
        viewModel.notifyListeners();
      },
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
        margin: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              width: 1,
              color: Colors.amber,
            ),
            color: viewModel.val == title
                ? Colors.amber
                : getColorWithOpacity(Colors.grey, 0.3)),
        child: text_helper(
          data: title,
          color: viewModel.val != title ? Colors.grey : white,
          size: fontSize14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  OrdersModel viewModelBuilder(
    BuildContext context,
  ) =>
      OrdersModel();
}
