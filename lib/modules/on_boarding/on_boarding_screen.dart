import 'package:flutter/material.dart';
import 'package:shop_app/models/page_view_model.dart';
import 'package:shop_app/modules/login/login_screen.dart';
import 'package:shop_app/shared/components/components.dart';
import 'package:shop_app/shared/components/constants.dart';
import 'package:shop_app/shared/network/local/shared_preferences_helper.dart';
import 'package:shop_app/shared/styles/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  bool isLastPage = false;

  List<PageViewModel> pageViewsList = [
    PageViewModel(
      image: Icons.one_k_rounded,
      title: 'On Boarding 1 Title',
      subTitle: 'On Boarding 1 Sub-Title',
    ),
    PageViewModel(
      image: Icons.two_k_rounded,
      title: 'On Boarding 2 Title',
      subTitle: 'On Boarding 2 Sub-Title',
    ),
    PageViewModel(
      image: Icons.three_k_rounded,
      title: 'On Boarding 3 Title',
      subTitle: 'On Boarding 3 Sub-Title',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    PageController pageViewController = PageController();
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsetsDirectional.only(end: 20),
        actions: [
          InkWell(
            child: Text('SKIP', style: TextStyle(color: defaultColor)),
            onTap: () {
              SharedPreferencesHelper.setData(
                IS_ONBOARDING_SHOWN_KEY,
                true,
              ).catchError((error) {
                throw 'error occurred while submitting onboarding shown status: ${error.toString()}';
              });
              navigateToAndRemove(context, LoginScreen());
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: PageView.builder(
                  controller: pageViewController,
                  itemBuilder: (context, index) =>
                      pageViewItemBuilder(context, pageViewsList[index]),
                  itemCount: pageViewsList.length,
                  onPageChanged: (index) {
                    isLastPage = (index == pageViewsList.length - 1)
                        ? true
                        : false;
                  },
                ),
              ),
            ),
            SizedBox(height: 150),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: Row(
                children: [
                  SmoothPageIndicator(
                    controller: pageViewController,
                    count: pageViewsList.length,
                    effect: ExpandingDotsEffect(activeDotColor: defaultColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (isLastPage) {
            SharedPreferencesHelper.setData(
              IS_ONBOARDING_SHOWN_KEY,
              true,
            ).catchError((error) {
              throw 'error occurred while submitting onboarding shown status: ${error.toString()}';
            });
            navigateToAndRemove(context, LoginScreen());
          }
          pageViewController.nextPage(
            duration: Duration(milliseconds: 750),
            curve: Curves.ease,
          );
        },
        shape: CircleBorder(),
        child: Icon(Icons.arrow_forward_ios, color: Colors.white),
      ),
    );
  }
}
