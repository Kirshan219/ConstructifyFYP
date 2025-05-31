import 'package:cached_network_image/cached_network_image.dart';
import 'package:constructify/ui/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:stacked/stacked.dart';

import '../../../common/apihelper/apihelper.dart';
import '../../../common/customwidget/button_helper.dart';
import '../../../common/customwidget/snakbar_helper.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../common/ui_helpers.dart';
import '../../../widgets/common/addservice/addservice.dart';
import 'admin_viewmodel.dart';

class AdminView extends StackedView<AdminViewModel> {
  const AdminView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    AdminViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
        appBar: AppBar(
          leading: InkWell(
            onTap: () => viewModel.logout(),
            child: const Icon(
              Icons.logout,
              color: white,
            ),
          ),
          backgroundColor: Theme.of(context).primaryColor,
          title: text_helper(
            data: "Admin Panel",
            color: white,
            size: fontSize18,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: SafeArea(
            child: Column(
          children: [
            c(context, "assets/user.png", "Users", "Update Status of all users",
                () => user(context, false)),
            c(context, "assets/user.png", "All Users", "All users",
                () => user(context, true)),
            c(context, "assets/service.png", "Service", "Update Service Status",
                () => service(context, viewModel)),
          ],
        )));
  }

  Widget c(
      BuildContext context, String img, String text, String text2, Function f) {
    return InkWell(
      onTap: () => f(),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color:
                getColorWithOpacity(Theme.of(context).primaryColorLight, 0.2)),
        child: Row(
          children: [
            Image.asset(
              img,
              height: 50,
              width: 50,
            ),
            horizontalSpaceSmall,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                text_helper(
                  data: text,
                  size: fontSize16,
                  fontWeight: FontWeight.bold,
                ),
                verticalSpaceTiny,
                text_helper(
                  data: text2,
                  size: fontSize12,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void service(BuildContext context, AdminViewModel vie) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            padding: const EdgeInsets.all(10),
            color: white,
            child: FutureBuilder(
              future: ApiHelper.getservice(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.hasData) {
                  return ListView.builder(
                    itemCount: snapshot.data.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () => addservice(
                            context,
                            snapshot.data[index]['number'] as Map,
                            snapshot.data[index]['number']['type'],
                            vie),
                        child: Container(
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
                                    imageUrl: snapshot.data[index]['user'][0]
                                        ['img'],
                                    imageBuilder: (context, imageProvider) =>
                                        ClipRRect(
                                      borderRadius: BorderRadius.circular(50),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Container(
                                          width:
                                              screenWidthCustom(context, 0.15),
                                          height:
                                              screenWidthCustom(context, 0.15),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      text_helper(
                                        data: snapshot.data[index]['user'][0]
                                            ['name'],
                                        size: fontSize14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      text_helper(
                                        data: snapshot.data[index]['user'][0]
                                            ['number'],
                                        size: fontSize10,
                                      ),
                                      text_helper(
                                        data: snapshot.data[index]['user'][0]
                                            ['email'],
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
                              rowtext(Iconsax.money5,
                                  snapshot.data[index]['number']['price']),
                              verticalSpaceMedium,
                              // button_helper(
                              //     onpress: () {
                              //       displayprogress(context);
                              //       ApiHelper.changeservicestatus(
                              //         snapshot.data[index]['number']['_id'],
                              //         context
                              //       );
                              //       hideprogress(context);
                              //       Navigator.pop(context);
                              //     },
                              //     width: screenWidth(context),
                              //     color: black,
                              //     child: Row(
                              //       mainAxisAlignment: MainAxisAlignment.center,
                              //       children: [
                              //         const Icon(Iconsax.status),
                              //         horizontalSpaceTiny,
                              //         text_helper(
                              //             data: "Change Status",
                              //             fontWeight: FontWeight.bold,
                              //             size: fontSize14),
                              //       ],
                              //     )),
                            ],
                          ),
                        ),
                      );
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
          );
        });
  }

  Future<void> addservice(
      BuildContext context, Map data, String typee, AdminViewModel vie) async {
    await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return Addservice(
            type: typee,
            data: data,
          );
        });
    vie.notifyListeners();
  }

  void user(BuildContext context, bool status) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            padding: const EdgeInsets.all(10),
            color: white,
            child: FutureBuilder(
              future: ApiHelper.allusers(),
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
                        if (status) {
                          return con(context, snapshot, index, status);
                        } else {
                          if (snapshot.data[index]['status'] == "true") {
                            return const SizedBox.shrink();
                          } else {
                            return con(context, snapshot, index, status);
                          }
                        }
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

  Widget con(
      BuildContext context, AsyncSnapshot snapshot, int index, bool status) {
    return Container(
      width: screenWidth(context),
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: CachedNetworkImage(
                  imageUrl: snapshot.data[index]['img'],
                  imageBuilder: (context, imageProvider) => Container(
                    width: screenWidthCustom(context, 0.12),
                    height: screenWidthCustom(context, 0.12),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  placeholder: (context, url) => displaysimpleprogress(context),
                  errorWidget: (context, url, error) => const Icon(
                    Icons.error,
                  ),
                ),
              ),
              horizontalSpaceMedium,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ro("name", snapshot.data[index]['name']),
                  ro("number", snapshot.data[index]['number']),
                  ro("email", snapshot.data[index]['email']),
                ],
              )
            ],
          ),
          verticalSpaceSmall,
          status
              ? snapshot.data[index]['status'] == "true"
                  ? button_helper(
                      onpress: () async => {
                            displayprogress(context),
                            await ApiHelper.updatestatus(
                                snapshot.data[index]["_id"], "false", context),
                            hideprogress(context),
                            Navigator.pop(context)
                          },
                      width: screenWidth(context),
                      child: text_helper(
                        data: "Suspend",
                        color: white,
                        size: fontSize10,
                        fontWeight: FontWeight.bold,
                      ))
                  : button_helper(
                      onpress: () async => {
                            displayprogress(context),
                            await ApiHelper.updatestatus(
                                snapshot.data[index]["_id"], "true", context),
                            hideprogress(context),
                            Navigator.pop(context)
                          },
                      width: screenWidth(context),
                      child: text_helper(
                        data: "Approve",
                        color: white,
                        size: fontSize10,
                        fontWeight: FontWeight.bold,
                      ))
              : button_helper(
                  onpress: () async => {
                        displayprogress(context),
                        await ApiHelper.updatestatus(
                            snapshot.data[index]["_id"], "true", context),
                        hideprogress(context),
                        Navigator.pop(context)
                      },
                  width: screenWidth(context),
                  child: text_helper(
                    data: "Approve",
                    color: white,
                    size: fontSize10,
                    fontWeight: FontWeight.bold,
                  ))
        ],
      ),
    );
  }

  Widget ro(String title, String des) {
    return Row(
      children: [
        text_helper(
          data: title,
          size: fontSize10,
          fontWeight: FontWeight.bold,
        ),
        horizontalSpaceSmall,
        text_helper(data: des, size: fontSize10),
      ],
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
  AdminViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      AdminViewModel();
}
