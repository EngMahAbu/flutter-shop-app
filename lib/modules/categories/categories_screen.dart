import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/cubit/home_page_cubit.dart';
import 'package:shop_app/layout/cubit/home_page_states.dart';
import '../../shared/components/components.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomePageCubit cubit = HomePageCubit.get(context)..getAllCategories();

    return BlocConsumer<HomePageCubit, HomePageStates>(
      listener: (context, state) {},
      builder: (context, state) => ConditionalBuilder(
        condition: cubit.categoriesList.isNotEmpty,
        builder: (context) => Padding(
          padding: const EdgeInsets.all(10),
          child: ListView.separated(
            itemBuilder: (context, index) =>
                categoryItemBuilder(cubit.categoriesList[index]),
            separatorBuilder: (context, index) => SizedBox(height: 10),
            itemCount: cubit.categoriesList.length,
          ),
        ),
        fallback: (context) => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
