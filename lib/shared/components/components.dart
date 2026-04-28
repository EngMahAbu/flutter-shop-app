import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shop_app/models/page_view_model.dart';
import 'package:shop_app/shared/styles/colors.dart';
import '../../models/categories/category.dart';
import '../../models/favorites/favorite_product.dart';
import '../../models/products/product.dart';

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

Widget buildGridViewItem({
  required Product product,
  required Function() onFavoriteClicked,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 4,
    children: [
      Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          Image(
            width: double.infinity,
            height: 250,
            image: NetworkImage(product.imageCover),
            fit: BoxFit.cover,
          ),
          if (product.priceAfterDiscount != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              color: Colors.red,
              child: Text(
                'Discount',
                style: TextStyle(
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
      SizedBox(
        height: 40,
        child: Text(
          product.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      Container(
        height: 50,
        padding: EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          children: [
            if (product.priceAfterDiscount != null)
              Text(
                '\$${product.priceAfterDiscount}',
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            if (product.priceAfterDiscount != null) SizedBox(width: 10),
            Text(
              '\$${product.price}',
              style: TextStyle(
                fontSize: 16,
                color: (product.priceAfterDiscount != null)
                    ? Colors.grey
                    : Colors.black,
                decoration: (product.priceAfterDiscount != null)
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            Spacer(),
            IconButton(
              onPressed: () =>
                  onFavoriteClicked.call(),
              icon: product.isFavorite
                  ? Icon(Icons.favorite, color: defaultColor)
                  : Icon(Icons.favorite_outline, color: Colors.grey),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget categoryItemBuilder(Category category) => Row(
  children: [
    Image(
      image: NetworkImage(category.image),
      height: 100,
      width: 100,
      fit: BoxFit.cover,
    ),
    SizedBox(width: 10),
    Text(
      category.name,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
    Spacer(),
    Icon(Icons.arrow_forward_ios, color: Colors.black),
  ],
);

Widget buildFavoriteItem({
  required FavoriteProduct product,
  required Function() onFavoriteClicked,
}) {
  return Container(
    height: 150,
    padding: EdgeInsets.symmetric(horizontal: 4),
    child: Row(
      children: [
        Stack(
          alignment: AlignmentDirectional.bottomEnd,
          children: [
            Image(
              width: 150,
              height: 150,
              image: NetworkImage(product.imageCover),
              fit: BoxFit.cover,
            ),
            if (product.priceAfterDiscount != null)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                color: Colors.red,
                child: Text(
                  'Discount',
                  style: TextStyle(
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  if (product.priceAfterDiscount != null)
                    Text(
                      '\$${product.priceAfterDiscount}',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  if (true) SizedBox(width: 10),
                  Text(
                    '\$${product.price}',
                    style: TextStyle(
                      fontSize: 16,
                      color: (product.priceAfterDiscount != null)
                          ? Colors.grey
                          : Colors.black,
                      decoration: (product.priceAfterDiscount != null)
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      onFavoriteClicked.call();
                    },
                    icon: Icon(Icons.favorite, color: defaultColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
