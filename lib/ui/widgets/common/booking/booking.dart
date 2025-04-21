import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../../common/app_colors.dart';
import '../../../common/customwidget/button_helper.dart';
import '../../../common/customwidget/text_helper.dart';
import '../../../common/ui_helpers.dart';
import 'booking_model.dart';

class Booking extends StackedView<BookingModel> {
  Booking({super.key, required this.snapshot, required this.index});
  AsyncSnapshot snapshot;
  int index;

  @override
  Widget builder(
    BuildContext context,
    BookingModel viewModel,
    Widget? child,
  ) {
    return Container(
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
            size: fontSize16,
            fontWeight: FontWeight.bold,
          ),
          verticalSpaceSmall,
          // text_helper(
          //   data: "Auction",
          //   size: fontSize14,
          //   fontWeight: FontWeight.bold,
          //   color: red,
          // ),
          // Wrap(
          //   children: [
          //     cat(
          //         context,
          //         viewModel,
          //         (int.parse(snapshot.data[index]['number']['price']) - 100)
          //             .toString()),
          //     cat(
          //         context,
          //         viewModel,
          //         (int.parse(snapshot.data[index]['number']['price']) - 50)
          //             .toString()),
          //     cat(context, viewModel, snapshot.data[index]['number']['price']),
          //     cat(
          //         context,
          //         viewModel,
          //         (int.parse(snapshot.data[index]['number']['price']) + 50)
          //             .toString()),
          //     cat(
          //         context,
          //         viewModel,
          //         (int.parse(snapshot.data[index]['number']['price']) + 100)
          //             .toString()),
          //   ],
          // ),
          // verticalSpaceSmall,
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
    );
  }

  Widget cat(BuildContext context, BookingModel viewModel, String title) {
    return InkWell(
      onTap: () {
        viewModel.price = title;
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
                  color: viewModel.price == title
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

  @override
  void onViewModelReady(BookingModel viewModel) {
    super.onViewModelReady(viewModel);
    viewModel.price = snapshot.data[index]['number']['price'];
  }

  @override
  BookingModel viewModelBuilder(
    BuildContext context,
  ) =>
      BookingModel();
}
