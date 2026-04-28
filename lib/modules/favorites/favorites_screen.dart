import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/cubit/home_page_cubit.dart';
import 'package:shop_app/layout/cubit/home_page_states.dart';
import 'package:shop_app/shared/components/components.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomePageCubit cubit = HomePageCubit.get(context)..getFavorites();

    return BlocConsumer<HomePageCubit, HomePageStates>(
      listener: (context, state) {},
      builder: (context, state) => ConditionalBuilder(
        condition: cubit.favoritesList.isNotEmpty,
        builder: (context) => ListView.separated(
          itemBuilder: (context, index) => buildFavoriteItem(
            product: cubit.favoritesList[index],
            onFavoriteClicked: () {
              cubit.removeProductFromFavorite(
                cubit.favoritesList[index].id,
                cubit.favoritesList[index].indexInProductsList,
                indexInFavoriteList: index
              );
            },
          ),
          separatorBuilder: (context, index) => SizedBox(height: 10),
          itemCount: cubit.favoritesList.length,
        ),
        fallback: (context) => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
