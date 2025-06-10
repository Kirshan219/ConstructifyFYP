import 'package:constructify/ui/common/customwidget/button_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stacked/stacked.dart';

import '../../../common/app_colors.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../common/customwidget/text_view_helper.dart';
import '../../../common/ui_helpers.dart';
import 'addservice_model.dart';

class Addservice extends StackedView<AddserviceModel> {
  Addservice({super.key, required this.data, required this.type});
  Map data;
  String type;
  // u -> user
  // b -> boardcast
  // p -> product
  // a -> auction

  @override
  Widget builder(
    BuildContext context,
    AddserviceModel viewModel,
    Widget? child,
  ) {
    return Container(
      width: screenWidth(context),
      height: screenHeightCustom(context, 0.7),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10), topRight: Radius.circular(10)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 10, 25, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  text_helper(
                    data: type == "p"
                        ? "Add Product"
                        : type == "b"
                            ? "Bordcast"
                            : type == "a"
                                ? "Auction"
                                : "Add Service",
                    size: fontSize20,
                    fontWeight: FontWeight.bold,
                  ),
                  button_helper(
                    onpress: () => viewModel.back(),
                    child: Container(
                      padding: const EdgeInsetsDirectional.all(5),
                      child: const Icon(Icons.close),
                    ),
                  )
                ],
              ),
            ).animate(delay: 500.milliseconds).fade().moveY(begin: 50, end: 0),
            Container(
              width: screenWidth(context),
              padding: const EdgeInsetsDirectional.all(10),
              margin: const EdgeInsetsDirectional.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  text_view_helper(
                    hint: "Enter Title",
                    controller: viewModel.title,
                    prefix: const Icon(Icons.title),
                    formatter: [
                      FilteringTextInputFormatter.allow(getRegExpstring())
                    ],
                  )
                      .animate(delay: 700.milliseconds)
                      .fade()
                      .moveY(begin: 50, end: 0),
                  text_view_helper(
                    hint: "Enter Description",
                    controller: viewModel.des,
                    maxline: null,
                    prefix: const Icon(Icons.description),
                  )
                      .animate(delay: 900.milliseconds)
                      .fade()
                      .moveY(begin: 50, end: 0),
                  text_view_helper(
                    hint: "Enter Price",
                    controller: viewModel.price,
                    prefix: const Icon(Icons.currency_exchange),
                    textInputType: TextInputType.number,
                    formatter: [
                      FilteringTextInputFormatter.allow(getRegExpint())
                    ],
                  )
                      .animate(delay: 1300.milliseconds)
                      .fade()
                      .moveY(begin: 50, end: 0),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                viewModel.update
                    ? button_helper(
                            onpress: () => viewModel.delete(data, context),
                            color: red,
                            width: screenWidthCustom(context, 0.4),
                            child: text_helper(
                                data: 'delete',
                                fontWeight: FontWeight.bold,
                                color: white,
                                size: fontSize14))
                        .animate(delay: 1700.milliseconds)
                        .fade()
                        .moveY(begin: 50, end: 0)
                    : const SizedBox.shrink(),
                button_helper(
                        onpress: () =>
                            viewModel.addservice(context, data, type),
                        width: screenWidthCustom(context, 0.4),
                        color: viewModel.update ? black : red,
                        child: text_helper(
                            data: viewModel.update
                                ? "update"
                                : type == "p"
                                    ? "Add Product"
                                    : type == "b"
                                        ? "Bordcast"
                                        : type == "a"
                                            ? "Add Auction"
                                            : "Add Service",
                            fontWeight: FontWeight.bold,
                            color: white,
                            size: fontSize14))
                    .animate(delay: 1700.milliseconds)
                    .fade()
                    .moveY(begin: 50, end: 0),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onViewModelReady(AddserviceModel viewModel) =>
      viewModel.first(data, type);

  @override
  AddserviceModel viewModelBuilder(
    BuildContext context,
  ) =>
      AddserviceModel();
}
