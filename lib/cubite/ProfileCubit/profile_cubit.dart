import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:shop_app/Models/bannerModel.dart';
import 'package:shop_app/Models/categoryModel.dart';
import 'package:shop_app/Models/productsModel.dart';
import 'package:shop_app/Models/userModel.dart';
import 'package:shop_app/Screens/CartScreen.dart';
import 'package:shop_app/Screens/CategoryScreen.dart';
import 'package:shop_app/Screens/FavouriteScreen.dart';
import 'package:shop_app/Screens/HomeScreen.dart';
import 'package:shop_app/Screens/ProfileScreen.dart';
import 'package:shop_app/Uitls/constants.dart';
import 'package:shop_app/shared/network/cashe.dart';
part 'profile_state.dart';

class profileCubit extends Cubit<profileState> {
  profileCubit() : super(profileInitial());

  int buttonNavegatorIndex = 0;
  List<Widget> ScreensLayout = [
    Homescreen(),
    CategoryScreen(),
    FavouriteScreen(),
    Cartscreen(),
    ProfileScreen()
  ];

  void ChangeNavegatorIndex({required int index}) {
    buttonNavegatorIndex = index;
    emit(ChangeButtonNavigator());
  }

  /////////

  UserModel? userModel;
  Future<void> GetUderData() async {
    emit(UserDataLoading());
    Response response = await http.get(
        Uri.parse("https://student.valuxapps.com/api/profile"),
        headers: {"Authorization": token!, "lang": "en"});
    var responseData = jsonDecode(response.body);
    print("Response from API: $responseData");
    if (responseData["status"] == true) {
      userModel = UserModel.fromJson(responseData);
      print("response is : $responseData");
      emit(UserDataSuccessful());
    } else {
      print("response is : $responseData");
      emit(UserDataError(error: responseData["message"]));
    }
  }

  /////
  List<BannerModel> banner = [];
  void GetBanners() async {
    emit(BannerLoading());
    Response response = await http.get(
      Uri.parse("https://student.valuxapps.com/api/banners"),
    );
    var responseData = jsonDecode(response.body);
    if (responseData["status"] == true) {
      for (var element in responseData["data"]) {
        banner.add(BannerModel.fromJson(data: element));
      }
      emit(BannerSuccessful());
    } else {
      emit(BannerError());
    }
  }

////

  List<CategoryModel> categories = [];
  void GetCategories() async {
    emit(CategoryLoading());
    Response response = await http.get(
        Uri.parse("https://student.valuxapps.com/api/categories"),
        headers: {
          "lang": "en",
        });
    var responseData = jsonDecode(response.body);
    if (responseData["status"] == true) {
      for (var element in responseData["data"]["data"]) {
        categories.add(CategoryModel.fromJson(data: element));
      }
      emit(CategorySuccessful());
    } else {
      emit(CategoryError());
    }
  }

  ////////////

  List<ProductModel> product = [];
  void GetProduct() async {
    emit(ProductLoading());
    Response response = await http
        .get(Uri.parse("https://student.valuxapps.com/api/home"), headers: {
      "Authorization": token!,
      "lang": "en",
    });
    var responseData = jsonDecode(response.body);
    print("products data is :$responseData");
    if (responseData["status"] == true) {
      for (var element in responseData["data"]["products"]) {
        product.add(ProductModel.fromJson(data: element));
      }
      emit(ProductSuccessful());
    } else {
      emit(ProductError());
    }
  }

  ////

  List<ProductModel> SearchProduct = [];
  void SearchProducts({required String word}) async {
    SearchProduct = product
        .where((element) =>
            element.name!.toLowerCase().startsWith(word.toLowerCase()))
        .toList();
    emit(SearchProductSuccessful());
  }

  ////
  List<ProductModel> fav = [];
  // set لا يوجد تكرار

  Set<String> favId = {};
  Future<void> GetFavourites() async {
    emit(GetFavouriteLoading());
    fav.clear();
    Response response = await http.get(
        Uri.parse("https://student.valuxapps.com/api/favorites"),
        headers: {
          "lang": "en",
          "Authorization": token!,
        });
    var responseBody = jsonDecode(response.body);
    if (responseBody["status"] == true) {
      for (var element in responseBody["data"]["data"]) {
        fav.add(ProductModel.fromJson(data: element["product"]));
        favId.add(element["product"]["id"].toString());
      }
      print("fave product is : ${fav.length}");
      emit(GetFavouriteSuccessful());
    } else {
      emit(GetFavouriteError());
    }
  }

/////

  void RemoveAndAddFavourite({required String idProduct}) async {
    Response response = await http.post(
        Uri.parse("https://student.valuxapps.com/api/favorites"),
        headers: {
          "lang": "en",
          "Authorization": token!,
        },
        body: {
          "product_id": idProduct
        });
    var responseBody = jsonDecode(response.body);
    if (responseBody["status"] == true) {
      if (fav.contains(idProduct) == true) {
        favId.remove(idProduct);
      } else {
        favId.add(idProduct);
      }
      await GetFavourites();
      emit(AddAndRemoveSuccessful());
    } else {
      emit(AddAndRemoveError());
    }
  }

/////
  List<ProductModel> cartProduct = [];
  int totalprice = 0;
  Set<String> idCart = {};
  Future<void> GetCart() async {
    emit(CartLoading());
    cartProduct.clear();
    Response response = await http.get(
      Uri.parse("https://student.valuxapps.com/api/carts"),
      headers: {
        "lang": "en",
        "Authorization": token!,
      },
    );
    var responseBody = jsonDecode(response.body);
    totalprice = responseBody["data"]["total"].toInt();
    if (responseBody["status"] == true) {
      for (var element in responseBody["data"]["cart_items"]) {
        idCart.add(element["product"]["id"].toString());
        cartProduct.add(ProductModel.fromJson(data: element["product"]));
      }
      emit(CartSuccessful());
      print("number of cart : ${cartProduct.length}");
    } else {
      emit(CartError());
    }
  }

/////

  void AddAndRemoveProductFromCart({required String id}) async {
    Response response = await http.post(
        Uri.parse("https://student.valuxapps.com/api/carts"),
        headers: {"lang": "en", "Authorization": token!},
        body: {"product_id": id});

    var responseBody = jsonDecode(response.body);
    if (responseBody["status"] == true) {
      idCart.contains(id) == true ? idCart.remove(id) : idCart.add(id);
      await GetCart();
      emit(AddAndRemoveCartSuccessful());
    } else {
      emit(AddAndRemoveCartError());
    }
  }

//////////////

  void ChangePassword(
      {required String userCurrentPassword,
      required String newPassword}) async {
    emit(ChangPasswordLoading());
    Response response = await http.post(
        Uri.parse("https://student.valuxapps.com/api/change-password"),
        headers: {
          "lang": "en",
          "Authorization": token!
        },
        body: {
          "current_password": userCurrentPassword,
          "new_password": newPassword
        });
    var responseBody = jsonDecode(response.body);
    if (responseBody["status"] == true) {
      await Cashe.save(key: "password", value: newPassword);
      currentPassword = await Cashe.get(key: "password");
      emit(ChangPasswordSuccessful());
    } else {
      emit(ChangPasswordError(responseBody["message"]));
    }
  }

////

  List<ProductModel> products = [];
  Future<void> getProductsByCategory(int categoryId) async {
    emit(ProductLoading());

    try {
      Response response = await http.get(
        Uri.parse(
            "https://student.valuxapps.com/api/products?category_id=$categoryId"),
        headers: {
          "Authorization": token!,
          "lang": "en",
        },
      );

      var responseData = jsonDecode(response.body);
      print("products data is: $responseData");

      if (responseData["status"] == true) {
        products.clear();
        for (var element in responseData["data"]["data"]) {
          products.add(ProductModel.fromJson(data: element));
        }
        emit(ProductSuccessful());
      } else {
        emit(ProductError());
      }
    } catch (error) {
      print("Error: $error");
      emit(ProductError());
    }
  }

  //////////////////////////////////////////

  void updateUserData(
      {required String name,
      required String email,
      required String phone}) async {
    emit(ChangDataLoading());
    try {
      Response response = await http.put(
          Uri.parse("https://student.valuxapps.com/api/update-profile"),
          headers: {
            "Authorization": token!,
            "lang": "en"
          },
          body: {
            "name": name,
            "phone": phone,
            "email": email,
          });
      var responseBody = jsonDecode(response.body);
      if (responseBody["status"] == true) {
        await GetUderData();
        emit(ChangDataSuccessful());
      } else {
        emit(ChangDataError(responseBody["message"]));
      }
    } catch (error) {
      emit(ChangDataError(error.toString()));
    }
  }
}
