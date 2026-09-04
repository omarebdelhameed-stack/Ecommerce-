const String imagePath = 'assets/images';
const String iconPath = 'assets/icon';

abstract class AppImages {
  // Images
  static const String splashScreen = '$imagePath/splash.png';
  static const String routeImage = '$imagePath/route.png';
  static const String routeAppBar = '$imagePath/routeAppBar.png';
  static const String shop1 = '$imagePath/shop1.png';
  static const String shop2 = '$imagePath/shop2.png';
  static const String shop3 = '$imagePath/shop3.png';
}

abstract class IconImages {
  // Bottom Navigation
  static const String homeIcon = '$iconPath/home.png';
  static const String homeSelectedIcon = '$iconPath/selectedHome.png';

  static const String categoryIcon = '$iconPath/category.png';
  static const String categorySelectedIcon = '$iconPath/selectedCategory.png';

  static const String favIcon = '$iconPath/fav.png';
  static const String favSelectedIcon = '$iconPath/selectedFav.png';

  static const String profileIcon = '$iconPath/profile.png';
  static const String profileSelectedIcon =
      '$iconPath/selectedProfile.png';

  // Cart
  static const String vectorIcon = '$iconPath/vector.png';

  // Other Icons
  static const String addToCartIcon = '$iconPath/addToCart.png';
  static const String minceIcon = '$iconPath/mince.png';
  static const String plusIcon = '$iconPath/plus.png';
  static const String unFavIcon = '$iconPath/unFav.png';

  // Password
  static const String hideIcon = '$iconPath/hide.png';

}
abstract class ListImages {
  static const List<String> shop = [
    '$imagePath/shop2.png',
    '$imagePath/shop1.png',
    '$imagePath/shop3.png',
  ];
}