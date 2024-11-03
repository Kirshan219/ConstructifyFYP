import 'package:constructify/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter_svg/svg.dart';
import 'package:constructify/ui/common/ui_helpers.dart';

import '../../common/customwidget/text_helper.dart';
import 'startup_viewmodel.dart';

class StartupView extends StackedView<StartupViewModel> {
  const StartupView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    StartupViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
        body: SafeArea(
            child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            "assets/login.svg",
            width: screenWidthCustom(context, 0.5),
            height: screenWidthCustom(context, 0.5),
          ).animate(delay: 300.milliseconds).fade().moveY(begin: 50, end: 0),
          verticalSpaceLarge,
          text_helper(
            data: "Constructify",
            fontWeight: FontWeight.bold,
            size: fontSize20,
          ).animate(delay: 500.milliseconds).fade().moveY(begin: 50, end: 0),
          verticalSpaceSmall,
          const CircularProgressIndicator()
        ],
      ),
    )));
  }

  @override
  StartupViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      StartupViewModel();

  @override
  void onViewModelReady(StartupViewModel viewModel) => SchedulerBinding.instance
      .addPostFrameCallback((timeStamp) => viewModel.runStartupLogic());
}
