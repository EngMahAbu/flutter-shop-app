import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/cubit/home_page_states.dart';
import 'package:shop_app/models/products/all_products_response.dart';
import 'package:shop_app/models/products/product.dart';
import 'package:shop_app/shared/network/remote/dio_helper.dart';
import '../../modules/all_products/all_products_screen.dart';
import '../../modules/categories/categories_screen.dart';
import '../../modules/favorites/favorites_screen.dart';
import '../../modules/settings/settings_screen.dart';

class HomePageCubit extends Cubit<HomePageStates> {
  HomePageCubit() : super(HomePageInitialState());

  static HomePageCubit get(BuildContext context) => BlocProvider.of(context);

  int bottomNavIndex = 0;
  List<Widget> bottomNavScreens = [
    AllProductsScreen(),
    CategoriesScreen(),
    FavoritesScreen(),
    SettingsScreen(),
  ];

  List<Product> productsList = [];

  void changeBottomNavIndex(int clickedIndex) {
    bottomNavIndex = clickedIndex;
    emit(HomePageBottomNavChangedState());
  }

  void getAllProducts() {
    emit(ProductsGetAllLoadingState());

    DioHelper.getAllProducts()
        .then((response) {
          var productsResponse = AllProductsResponse.fromJson(response.data);
          productsList = productsResponse.products;
          emit(ProductsGetAllSuccessState());
        })
        .catchError((error) {
          emit(ProductsGetAllErrorState());
          throw 'error occurred while retrieving all products: ${error.toString()}';
        });
  }
}
