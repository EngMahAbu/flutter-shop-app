import 'package:flutter/material.dart';
import 'package:shop_app/models/page_view_model.dart';

Widget pageViewItemBuilder(BuildContext context, PageViewModel pageView) =>
    Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 200,
          height: 200,
          child: Icon(pageView.image, size: 200),
        ),
        SizedBox(height: 100),
        Text(pageView.title, style: Theme.of(context).textTheme.titleLarge),
        SizedBox(height: 20),
        Text(pageView.subTitle, style: Theme.of(context).textTheme.titleMedium),
      ],
    );

void navigateTo(BuildContext context, Widget targetPage) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => targetPage));
}

void navigateToAndRemove(BuildContext context, Widget targetPage) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => targetPage),
    (route) => false,
  );
}
