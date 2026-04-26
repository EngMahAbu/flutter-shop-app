import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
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

Widget formField({
  required String label,
  IconData? prefixIcon,
  IconData? suffixIcon,
  Function? onSuffixIconTapped,
  TextInputType? inputType,
  bool hidePassword = false,
  TextEditingController? controller,
  Function(String?)? validator,
  Function(String?)? onSubmit,
}) => TextFormField(
  controller: controller,
  decoration: InputDecoration(
    border: OutlineInputBorder(),
    prefixIcon: Icon(prefixIcon),
    suffixIcon: (suffixIcon != null)
        ? InkWell(
            onTap: () => onSuffixIconTapped?.call(),
            child: Icon(suffixIcon),
          )
        : null,
    labelText: label,
  ),
  onFieldSubmitted: (value) => onSubmit?.call(value),
  obscureText: hidePassword,
  validator: (value) => validator?.call(value),
  keyboardType: inputType,
);

void showToast({
  required String message,
  Color textColor = Colors.white,
  double textSize = 16.0,
  Color backgroundColor = Colors.red,
  ToastGravity position = ToastGravity.BOTTOM,
  Toast duration = Toast.LENGTH_SHORT,
}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: duration,
    gravity: position,
    timeInSecForIosWeb: 1,
    backgroundColor: backgroundColor,
    textColor: textColor,
    fontSize: textSize,
  );
}
