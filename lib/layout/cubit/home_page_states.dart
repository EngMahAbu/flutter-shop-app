abstract class HomePageStates {}

// Home Page
class HomePageInitialState extends HomePageStates {}

class HomePageBottomNavChangedState extends HomePageStates {}

// Products
class ProductsGetAllLoadingState extends HomePageStates {}

class ProductsGetAllSuccessState extends HomePageStates {}

class ProductsGetAllErrorState extends HomePageStates {}

class ProductMarkedFavoriteSuccessState extends HomePageStates {
  late final String message;

  ProductMarkedFavoriteSuccessState(this.message);
}

class ProductMarkedFavoriteErrorState extends HomePageStates {}

class ProductUnmarkedFavoriteSuccessState extends HomePageStates {
  late final String message;

  ProductUnmarkedFavoriteSuccessState(this.message);
}

class ProductUnmarkedFavoriteErrorState extends HomePageStates {}

class FavoritesGetAllLoadingState extends HomePageStates {}

class FavoritesGetAllSuccessState extends HomePageStates {}

class FavoritesGetAllErrorState extends HomePageStates {}

// Categories
class CategoriesGetAllLoadingState extends HomePageStates {}

class CategoriesGetAllSuccessState extends HomePageStates {}

class CategoriesGetAllErrorState extends HomePageStates {}

// Profile
class ProfileGetLoadingState extends HomePageStates {}

class ProfileGetSuccessState extends HomePageStates {
  final List<String> userData;

  ProfileGetSuccessState(this.userData);
}

class ProfileGetErrorState extends HomePageStates {}

class ProfileUpdateLoadingState extends HomePageStates {}

class ProfileUpdateSuccessState extends HomePageStates {}

class ProfileUpdateErrorState extends HomePageStates {}

class ProfileLogoutLoadingState extends HomePageStates {}

class ProfileLogoutSuccessState extends HomePageStates {}

class ProfileLogoutErrorState extends HomePageStates {}
