class AppLink {
  static const String server = "http://192.168.159.1:8080/econmmers";
  static const String imageStatec =
      "http://192.168.159.1:8080/econmmers/images";
  //====================image

  static const String imageCategories = "$imageStatec/categories_image";
  static const String imageItems = "$imageStatec/items_image";

  static const String test = "$server/test.php";

  //===================Home
  static const String homePage = "$server/home.php";

  //============================Auth

  static const String signUpLink = "$server/auth/singup.php";
  static const String verfiyCode = "$server/auth/verfiycode.php";
  static const String logIn = "$server/auth/login.php";

  //===================FORGET Password

  static const String checkEmail = "$server/forgetpassword/checkemail.php";
  static const String verfiyCodeForget =
      "$server/forgetpassword/verfiycode.php";
  static const String resetPassword =
      "$server/forgetpassword/resetpassword.php";

  //===================Categories

  static const String categoriesView = "$server/categories/view.php";
  // static const String itemsView =
  //     "$server/";
  //===================Items
  static const String itemsView = "$server/items/items.php";
}
