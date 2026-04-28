import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/cubit/home_page_cubit.dart';
import 'package:shop_app/layout/cubit/home_page_states.dart';
import '../../shared/components/components.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomePageCubit cubit = HomePageCubit.get(context);

    return BlocConsumer<HomePageCubit, HomePageStates>(
      listener: (context, state) {},
      builder: (context, state) => GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.75,
        crossAxisSpacing: 2,
        padding: EdgeInsets.symmetric(horizontal: 4),
        children: List.generate(
          cubit.productsList.length,
          (index) => buildGridViewItem(
            product: cubit.productsList[index],
            onFavoriteClicked: () {
              if (cubit.productsList[index].isFavorite) {
                cubit.removeProductFromFavorite(cubit.productsList[index].id, index);
              } else {
                cubit.addProductToFavorite(cubit.productsList[index].id, index);
              }
            },
          ),
        ),
      ),
    );
  }
}
