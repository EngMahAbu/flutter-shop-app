import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/cubit/home_page_states.dart';
import 'package:shop_app/models/categories/categories_response.dart';
import 'package:shop_app/models/favorites/get_favorites_response.dart';
import 'package:shop_app/models/products/all_products_response.dart';
import 'package:shop_app/models/products/product.dart';
import 'package:shop_app/shared/network/remote/dio_helper.dart';
import '../../models/categories/category.dart';
import '../../models/favorites/favorite_product.dart';
import '../../modules/all_products/all_products_screen.dart';
import '../../modules/categories/categories_screen.dart';
import '../../modules/favorites/favorites_screen.dart';
import '../../modules/profile/profile_screen.dart';
import '../../shared/components/constants.dart';
import '../../shared/network/local/shared_preferences_helper.dart';

class HomePageCubit extends Cubit<HomePageStates> {
  HomePageCubit() : super(HomePageInitialState());

  static HomePageCubit get(BuildContext context) => BlocProvider.of(context);

  int bottomNavIndex = 0;
  List<Widget> bottomNavScreens = [
    AllProductsScreen(),
    CategoriesScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  List<Product> productsList = [];
  List<Category> categoriesList = [];
  List<FavoriteProduct> favoritesList = [];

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
          getFavorites();
        })
        .catchError((error) {
          emit(ProductsGetAllErrorState());
          throw 'error occurred while retrieving all products: ${error.toString()}';
        });
  }

  void getAllCategories() {
    emit(CategoriesGetAllLoadingState());

    DioHelper.getAllCategories()
        .then((response) {
          var categoriesResponse = CategoriesResponse.fromJson(response.data);
          categoriesList = categoriesResponse.categories;
          emit(CategoriesGetAllSuccessState());
        })
        .catchError((error) {
          emit(CategoriesGetAllErrorState());
          throw 'error occurred while retrieving all categories: ${error.toString()}';
        });
  }

  void getFavorites() async {
    emit(FavoritesGetAllLoadingState());
    String? userToken = await SharedPreferencesHelper.getString(USER_TOKEN_KEY);

    DioHelper.getFavorites(userToken!)
        .then((response) {
          var favoritesResponse = GetFavoritesResponse.fromJson(response.data);
          favoritesList = favoritesResponse.products;
          for (var favoriteProduct in favoritesList) {
            for (int index = 0; index < productsList.length; index++) {
              if (productsList[index].id == favoriteProduct.id) {
                productsList[index].isFavorite = true;
                favoriteProduct.indexInProductsList = index;
                break;
              }
            }
          }
          emit(FavoritesGetAllSuccessState());
        })
        .catchError((error) {
          emit(FavoritesGetAllErrorState());
          throw 'error occurred while retrieving favorites: ${error.toString()}';
        });
  }

  void addProductToFavorite(String productId, int index) async {
    productsList[index].isFavorite = true;
    emit(ProductMarkedFavoriteSuccessState(''));

    String? userToken = await SharedPreferencesHelper.getString(USER_TOKEN_KEY);

    DioHelper.addToFavorites(
      userToken!,
      productId,
    ).then((response) {}).catchError((error) {
      productsList[index].isFavorite = false;
      emit(ProductMarkedFavoriteErrorState());
      throw 'error occurred while marking as favorite: ${error.toString()}';
    });
  }

  void removeProductFromFavorite(
    String productId,
    int index, {
    int? indexInFavoriteList,
  }) async {
    productsList[index].isFavorite = false;
    emit(ProductUnmarkedFavoriteSuccessState(''));

    String? userToken = await SharedPreferencesHelper.getString(USER_TOKEN_KEY);

    DioHelper.removeFromFavorites(userToken!, productId)
        .then((response) {
          if (indexInFavoriteList != null) {
            favoritesList.removeAt(indexInFavoriteList);
          }
          emit(ProductUnmarkedFavoriteSuccessState(''));
        })
        .catchError((error) {
          productsList[index].isFavorite = true;
          emit(ProductUnmarkedFavoriteErrorState());
          throw 'error occurred while unmarking favorite: ${error.toString()}';
        });
  }

  void getProfileInfo() async {
    emit(ProfileGetLoadingState());
    // Get Profile Info from cache as the used API doesn't provide this
    await SharedPreferencesHelper.getStringList(USER_DATA_LIST_KEY)
        .then((userInfoList) {
          emit(ProfileGetSuccessState(userInfoList ?? []));
        })
        .catchError((error) {
          emit(ProfileGetErrorState());
          throw 'error occurred while retrieving user data: ${error.toString()}';
        });
  }

  void updateProfileInfo(String name, String email, String phone) async {
    emit(ProfileUpdateLoadingState());

    String? userToken = await SharedPreferencesHelper.getString(USER_TOKEN_KEY);

    DioHelper.updateProfile(userToken!, name, email, phone)
        .then((response) async {
          await SharedPreferencesHelper.setData(USER_DATA_LIST_KEY, [
            name,
            email,
            phone,
          ]);
          emit(ProfileUpdateSuccessState());
        })
        .catchError((error) {
          emit(ProfileUpdateErrorState());
          throw 'error occurred while updating profile: ${error.toString()}';
        });
  }

  void logout() {
    emit(ProfileLogoutLoadingState());

    SharedPreferencesHelper.removeData(USER_TOKEN_KEY)
        .then((response) async {
          await SharedPreferencesHelper.removeData(USER_DATA_LIST_KEY);
          emit(ProfileLogoutSuccessState());
        })
        .catchError((error) {
          emit(ProfileLogoutErrorState());
          throw 'error occurred while logging out: ${error.toString()}';
        });
  }
}
